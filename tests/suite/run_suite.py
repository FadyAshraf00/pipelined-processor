#!/usr/bin/env python3
"""
Run the regression suite on the processor in ModelSim and compare every run
with the golden model.

    python run_suite.py [--vsim DIR] [--only PATTERN] [--modes static,dynamic]

For each program and each build (static / dynamic prediction):
  * run 1: no hardware interrupt         -> registers, SP, flags, every OUT
                                              value and all 4096 memory words
                                              must equal the golden model
  * run 2: hardware interrupt at a random cycle while the program runs ->
           same results; the handler's counter M[EF0] must be 1; the stack
           area F00..FFF is not compared (it holds the pushed return address)

Writes report.txt (summary + every mismatch).
"""
import argparse
import json
import os
import random
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
PHASE2 = os.path.abspath(os.path.join(HERE, "..", ".."))
RTL = os.path.join(PHASE2, "rtl_backup_original")
WORK = os.path.join(HERE, "work_sim")

RTL_FILES = ["Alu.vhd", "CCR_Reg.vhd", "control_unit.vhd", "Dynamic_predictor.vhd",
             "forwarding_unit.vhd", "Hazard_unit.vhd", "memory.vhd", "pc.vhd", "reg_file.vhd",
             "sp.vhd", "pipeline registers/IF_ID.vhd", "pipeline registers/ID_EX1.vhd",
             "pipeline registers/EX1_EX2.vhd", "pipeline registers/EX2_MEM.vhd",
             "pipeline registers/MEM_WB.vhd", "stages/fetch_stage.vhd", "stages/decode_stage.vhd",
             "stages/ex1_stage.vhd", "stages/ex2_stage.vhd", "stages/mem_stage.vhd",
             "stages/wb_stage.vhd", "processor.vhd"]


def fwd(p):
    return p.replace("\\", "/")


def sh(cmd, log):
    with open(log, "w") as f:
        r = subprocess.run(cmd, cwd=WORK, stdout=f, stderr=subprocess.STDOUT)
    return r.returncode


def compile_all(vsim_dir):
    os.makedirs(WORK, exist_ok=True)
    do = ["vlib work", "vmap work work"]
    for f in RTL_FILES:
        do.append(f"vcom -2008 -quiet {{{fwd(os.path.join(RTL, f))}}}")
    do.append(f"vcom -2008 -quiet {{{fwd(os.path.join(HERE, 'tb_suite.vhd'))}}}")
    do.append("quit -f")
    with open(os.path.join(WORK, "compile.do"), "w") as f:
        f.write("onerror {quit -code 1 -f}\n" + "\n".join(do) + "\n")
    rc = sh([os.path.join(vsim_dir, "vsim"), "-c", "-do", "compile.do"], os.path.join(WORK, "compile.log"))
    if rc:
        sys.exit("compile failed, see " + os.path.join(WORK, "compile.log"))


def plan_runs(progs):
    rng = random.Random(2026)
    runs = []
    for p in progs:
        runs.append((p, 0))
        if p["steps"] >= 30:
            runs.append((p, rng.randint(8, p["steps"] - 15)))
    return runs


def write_do(runs, mode):
    res = fwd(os.path.join(WORK, f"res_{mode}.txt"))
    dumps = os.path.join(WORK, f"dump_{mode}")
    os.makedirs(dumps, exist_ok=True)
    L = ["onerror {resume}", f"set fp [open {{{res}}} w]", "close $fp"]
    for p, hw in runs:
        mem = fwd(os.path.join(HERE, "programs", p["name"] + ".mem"))
        cyc = 2 * p["est_cycles"] + 150 + (80 if hw else 0)
        tag = f"{p['name']}_{hw}"
        L += ["restart -f",
              f"force -deposit /tb_suite/hw_at {hw}",
              f"force -deposit /tb_suite/in_val 32'h{p['in_val']:08X}",
              f"mem load -infile {{{mem}}} -format hex /tb_suite/dut/mem/ram/ram",
              f"run {cyc * 10} ns",
              f"set fp [open {{{res}}} a]",
              f"puts $fp \"RUN {tag} R [examine -radix hex /tb_suite/dut/decode/rf/regs] "
              f"SP [examine -radix hex /tb_suite/dut/sp] CCR [examine -radix bin /tb_suite/dut/ex1/ccr_q] "
              f"PC [examine -radix hex /tb_suite/dut/pc] "
              f"OC [examine -radix dec /tb_suite/outcnt] OL [examine -radix hex /tb_suite/outlog]\"",
              "close $fp",
              f"mem save -outfile {{{fwd(os.path.join(dumps, tag + '.mem'))}}} -format hex "
              f"-wordsperline 1 -noaddress /tb_suite/dut/mem/ram/ram"]
    L.append("quit -f")
    path = os.path.join(WORK, f"run_{mode}.do")
    with open(path, "w") as f:
        f.write("\n".join(L) + "\n")
    return path


HEX = re.compile(r"[0-9A-Fa-fXxUuZz]+")


def parse_vec(s):
    return [int(t, 16) if re.fullmatch(r"[0-9A-Fa-f]+", t) else None for t in re.findall(r"\{?([0-9A-Za-z]+)\}?", s)]


def parse_results(mode):
    out = {}
    with open(os.path.join(WORK, f"res_{mode}.txt")) as f:
        for ln in f:
            m = re.match(r"RUN (\S+) R (.*) SP (\S+) CCR (\S+) PC (\S+) OC (\S+) OL (.*)$", ln.strip())
            if not m:
                continue
            tag, regs, sp, ccr, pc, oc, ol = m.groups()
            out[tag] = dict(regs=parse_vec(regs), sp=sp, ccr=ccr, pc=pc,
                            oc=int(oc) if oc.isdigit() else None, ol=parse_vec(ol))
    return out


def read_dump(path):
    vals = []
    with open(path) as f:
        for ln in f:
            ln = ln.split("//")[0].strip()
            for t in ln.split():
                vals.append(int(t, 16) if re.fullmatch(r"[0-9A-Fa-f]+", t) else None)
    return vals


def compare(p, hw, r, dump):
    errs = []
    if r is None:
        return ["no result (simulation error?)"]
    for i in range(8):
        if r["regs"][i] != p["regs"][i]:
            errs.append(f"R{i}={_h(r['regs'][i])} expected {p['regs'][i]:X}")
    try:
        sp = int(r["sp"], 16)
    except ValueError:
        sp = None
    if sp is None or (sp & 0xFFF) != p["sp"]:
        errs.append(f"SP={r['sp']} expected {p['sp']:X}")
    if r["ccr"] != f"{p['flags']:03b}":
        errs.append(f"flags={r['ccr']} expected {p['flags']:03b}")
    exp_out = p["out"][:256]
    if r["oc"] != len(p["out"]):
        errs.append(f"{r['oc']} OUTs expected {len(p['out'])}")
    got = r["ol"][:min(len(exp_out), 256)]
    for i, (a, b) in enumerate(zip(got, exp_out)):
        if a != b:
            errs.append(f"OUT#{i}={_h(a)} expected {b:X}")
            break
    if len(dump) != 4096:
        errs.append(f"memory dump has {len(dump)} words")
    else:
        bad = []
        for a in range(4096):
            exp = p["mem"][a]
            if hw and a >= 0xF00:
                continue
            if hw and a == 0xEF0:
                exp = 1
            if dump[a] != exp:
                bad.append(f"M[{a:03X}]={_h(dump[a])} expected {exp:X}")
        if bad:
            errs.append(f"{len(bad)} memory words differ: " + ", ".join(bad[:4]))
    return errs


def _h(v):
    return "X" if v is None else f"{v:X}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--vsim", default="E:/FPGAlite/modelsim_ase/win32aloem")
    ap.add_argument("--only", default="")
    ap.add_argument("--modes", default="static,dynamic")
    ap.add_argument("--no-hw", action="store_true")
    ap.add_argument("--skip-sim", action="store_true", help="only compare existing results")
    a = ap.parse_args()

    progs = json.load(open(os.path.join(HERE, "expected.json")))
    if a.only:
        progs = [p for p in progs if re.search(a.only, p["name"])]
    runs = plan_runs(progs)
    if a.no_hw:
        runs = [r for r in runs if r[1] == 0]
    if not a.skip_sim:
        compile_all(a.vsim)

    report, total_fail, total = [], 0, 0
    for mode in a.modes.split(","):
        dyn = "true" if mode == "dynamic" else "false"
        if not a.skip_sim:
            do = write_do(runs, mode)
            t0 = time.time()
            sh([os.path.join(a.vsim, "vsim"), "-c", f"-gDYN={dyn}", "-do", os.path.basename(do),
                "work.tb_suite"], os.path.join(WORK, f"sim_{mode}.log"))
            print(f"{mode}: simulated {len(runs)} runs in {time.time() - t0:.0f} s")
        results = parse_results(mode)
        fails = 0
        for p, hw in runs:
            tag = f"{p['name']}_{hw}"
            dpath = os.path.join(WORK, f"dump_{mode}", tag + ".mem")
            dump = read_dump(dpath) if os.path.exists(dpath) else []
            errs = compare(p, hw, results.get(tag), dump)
            total += 1
            if errs:
                fails += 1
                report.append(f"FAIL [{mode}] {p['name']} ({p['title']}, {p['family']} {p['variant']}) "
                              f"hw_cycle={hw} PC={results.get(tag, {}).get('pc')}: " + "; ".join(errs[:6]))
        total_fail += fails
        print(f"{mode}: {len(runs) - fails}/{len(runs)} runs passed")

    summary = (f"{len(progs)} programs, {total} runs, {total - total_fail} passed, {total_fail} failed\n")
    with open(os.path.join(HERE, "report.txt"), "w") as f:
        f.write(summary + "\n".join(report) + "\n")
    print(summary.strip())
    for ln in report[:30]:
        print(ln)


if __name__ == "__main__":
    main()
