"""
Algorithm programs ("kernels"), modelled on classic problems from
problem-solving sites (LeetCode / Codeforces / textbook exercises).

Each kernel is a function kernel(rng) -> dict with
    name  : short problem name
    body  : assembly of the main program (runs from label main, HLT appended)
    subs  : list of library routine names it CALLs (MUL, DIV)
    extra : extra subroutine text (placed after HLT)
    data  : {address: 32-bit value}  input data
    in_val: value on IN.PORT (optional)
    out   : expected list of OUT values      (checked against the golden model)
    mem   : expected {address: value}        (checked against the golden model)

Memory map: code 010..5FF, interrupt handlers 600..6FF, input data 800..BFF,
work/results 900.. / C00.., interrupt counters EF0..EF2, stack below FFF.
All numbers in the assembly use 0x (the assembler's default radix is hex).
"""

M32 = 0xFFFFFFFF


def h(v):
    return f"0x{v & 0xFFFF:X}" if -0x8000 <= v <= 0xFFFF else None


def H(v):                       # 16-bit immediate text (v may be negative)
    v = int(v)
    assert -0x8000 <= v <= 0xFFFF, v
    return f"0x{v & 0xFFFF:X}"


def arr(base, values):
    return {base + i: v & M32 for i, v in enumerate(values)}


def s32(v):
    v &= M32
    return v - (1 << 32) if v & 0x80000000 else v


# --------------------------------------------------------------------------
# Library routines
# --------------------------------------------------------------------------
LIB = {
    # R3 = R1 * R2 (mod 2^32).  Clobbers R1, R2, R4.
    "MUL": """
mul:    LDM  R3, 0x0
mul_l:  LDM  R4, 0x1
        AND  R4, R2, R4
        JZ   mul_s
        ADD  R3, R3, R1
mul_s:  SHL  R1, 0x1
        SHR  R2, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET
""",
    # Unsigned R1 / R2 -> R3 quotient, R4 remainder (R2 > 0).
    # Clobbers R1; R5 is saved on the stack.
    "DIV": """
div:    PUSH R5
        LDM  R3, 0x0
        LDM  R4, 0x0
        LDM  R5, 0x20
div_l:  SHL  R4, 0x1
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R4
div_c:  SHL  R3, 0x1
        CMP  R4, R2
        JC   div_n
        SUB  R4, R4, R2
        INC  R3
div_n:  IADD R5, R5, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R5
        RET
""",
}


def K(name, body, data=None, out=None, mem=None, subs=(), extra="", in_val=0):
    return dict(name=name, body=body, data=data or {}, out=out or [],
                mem=mem or {}, subs=list(subs), extra=extra, in_val=in_val)


def rand_list(rng, n, lo, hi):
    return [rng.randint(lo, hi) for _ in range(n)]


# --------------------------------------------------------------------------
# Kernels
# --------------------------------------------------------------------------
def sum_array(rng):
    n = rng.randint(1, 24); a = rand_list(rng, n, -5000, 5000)
    s = sum(a) & M32
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x0
sa_l:   LDD  R4, 0x0(R1)
        ADD  R3, R3, R4
        INC  R1
        IADD R2, R2, -0x1
        JZ   sa_d
        JMP  sa_l
sa_d:   OUT  R3
        STD  R3, 0xC00(R0)
"""
    return K("Sum of Array", body, arr(0x800, a), [s], {0xC00: s})


def max_array(rng):
    n = rng.randint(1, 24); a = rand_list(rng, n, -1000, 1000)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDD  R3, 0x0(R1)
mx_l:   IADD R2, R2, -0x1
        JZ   mx_d
        INC  R1
        LDD  R4, 0x0(R1)
        SUB  R5, R3, R4
        JN   mx_u
        JMP  mx_l
mx_u:   MOV  R3, R4
        JMP  mx_l
mx_d:   OUT  R3
        STD  R3, 0xC00(R0)
"""
    m = max(a) & M32
    return K("Maximum Element", body, arr(0x800, a), [m], {0xC00: m})


def min_array(rng):
    n = rng.randint(1, 24); a = rand_list(rng, n, -1000, 1000)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDD  R3, 0x0(R1)
mn_l:   IADD R2, R2, -0x1
        JZ   mn_d
        INC  R1
        LDD  R4, 0x0(R1)
        SUB  R5, R4, R3
        JN   mn_u
        JMP  mn_l
mn_u:   MOV  R3, R4
        JMP  mn_l
mn_d:   OUT  R3
"""
    return K("Minimum Element", body, arr(0x800, a), [min(a) & M32])


def count_even(rng):
    n = rng.randint(1, 30); a = rand_list(rng, n, -300, 300)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x0
        LDM  R6, 0x1
ce_l:   LDD  R4, 0x0(R1)
        AND  R5, R4, R6
        JZ   ce_e
        JMP  ce_n
ce_e:   INC  R3
ce_n:   INC  R1
        IADD R2, R2, -0x1
        JZ   ce_d
        JMP  ce_l
ce_d:   OUT  R3
"""
    return K("Count Even Numbers", body, arr(0x800, a), [sum(1 for x in a if x % 2 == 0)])


def count_negative(rng):
    n = rng.randint(1, 30); a = rand_list(rng, n, -50, 50)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x0
cn_l:   LDD  R4, 0x0(R1)
        CMP  R4, R0
        JN   cn_y
        JMP  cn_n
cn_y:   INC  R3
cn_n:   INC  R1
        IADD R2, R2, -0x1
        JZ   cn_d
        JMP  cn_l
cn_d:   OUT  R3
"""
    return K("Count Negative Numbers", body, arr(0x800, a), [sum(1 for x in a if x < 0)])


def linear_search(rng):
    n = rng.randint(1, 20); a = rand_list(rng, n, 0, 40)
    t = rng.choice(a) if rng.random() < 0.7 else 99
    body = f"""
        LDM  R1, 0x800
        LDM  R2, 0x0
        LDM  R3, {H(n)}
        LDM  R4, {H(t)}
ls_l:   LDD  R5, 0x0(R1)
        CMP  R5, R4
        JZ   ls_f
        INC  R1
        INC  R2
        CMP  R2, R3
        JZ   ls_nf
        JMP  ls_l
ls_nf:  LDM  R2, 0xFFFF
ls_f:   OUT  R2
        STD  R2, 0xC00(R0)
"""
    r = a.index(t) if t in a else M32
    return K("Linear Search", body, arr(0x800, a), [r], {0xC00: r})


def binary_search(rng):
    n = rng.randint(1, 30); a = sorted(rng.sample(range(0, 500), n))
    t = rng.choice(a) if rng.random() < 0.7 else rng.randint(0, 500)
    body = f"""
        LDM  R1, 0x0
        LDM  R2, {H(n - 1)}
        LDM  R3, {H(t)}
        LDM  R7, 0x800
bs_l:   SUB  R4, R2, R1
        JN   bs_nf
        ADD  R4, R1, R2
        SHR  R4, 0x1
        ADD  R5, R4, R7
        LDD  R6, 0x0(R5)
        CMP  R6, R3
        JZ   bs_f
        JN   bs_lt
        IADD R2, R4, -0x1
        JMP  bs_l
bs_lt:  IADD R1, R4, 0x1
        JMP  bs_l
bs_nf:  LDM  R4, 0xFFFF
bs_f:   OUT  R4
"""
    # reference: same midpoint rule
    lo, hi, res = 0, n - 1, M32
    while lo <= hi:
        mid = (lo + hi) >> 1
        if a[mid] == t:
            res = mid; break
        if a[mid] < t:
            lo = mid + 1
        else:
            hi = mid - 1
    return K("Binary Search", body, arr(0x800, a), [res])


def reverse_array(rng):
    n = rng.randint(1, 25); a = rand_list(rng, n, -999, 999)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(0x800 + n - 1)}
rv_l:   SUB  R3, R2, R1
        JN   rv_d
        JZ   rv_d
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        SWAP R4, R5
        STD  R4, 0x0(R1)
        STD  R5, 0x0(R2)
        INC  R1
        IADD R2, R2, -0x1
        JMP  rv_l
rv_d:   LDD  R6, 0x800(R0)
        OUT  R6
"""
    r = a[::-1]
    return K("Reverse Array", body, arr(0x800, a), [r[0] & M32], arr(0x800, r))


def bubble_sort(rng):
    n = rng.randint(2, 14); a = rand_list(rng, n, -500, 500)
    body = f"""
        LDM  R6, {H(n - 1)}
bb_o:   LDM  R1, 0x800
        MOV  R2, R6
bb_i:   LDD  R3, 0x0(R1)
        LDD  R4, 0x1(R1)
        SUB  R5, R4, R3
        JN   bb_s
        JMP  bb_c
bb_s:   STD  R4, 0x0(R1)
        STD  R3, 0x1(R1)
bb_c:   INC  R1
        IADD R2, R2, -0x1
        JZ   bb_oe
        JMP  bb_i
bb_oe:  IADD R6, R6, -0x1
        JZ   bb_d
        JMP  bb_o
bb_d:   LDD  R1, 0x800(R0)
        OUT  R1
        LDD  R1, {H(0x800 + n - 1)}(R0)
        OUT  R1
"""
    s = sorted(a)
    return K("Bubble Sort", body, arr(0x800, a), [s[0] & M32, s[-1] & M32], arr(0x800, s))


def insertion_sort(rng):
    n = rng.randint(1, 14); a = rand_list(rng, n, -500, 500)
    body = f"""
        LDM  R1, 0x1
        LDM  R7, {H(n)}
is_o:   CMP  R1, R7
        JZ   is_d
        LDM  R6, 0x800
        ADD  R2, R6, R1
        LDD  R3, 0x0(R2)
is_i:   CMP  R2, R6
        JZ   is_p
        LDD  R4, -0x1(R2)
        SUB  R5, R3, R4
        JN   is_sh
        JMP  is_p
is_sh:  STD  R4, 0x0(R2)
        IADD R2, R2, -0x1
        JMP  is_i
is_p:   STD  R3, 0x0(R2)
        INC  R1
        JMP  is_o
is_d:
"""
    if n == 1:
        body = body.replace("        LDM  R1, 0x1\n", "        LDM  R1, 0x1\n", 1)
    return K("Insertion Sort", body, arr(0x800, a), [], arr(0x800, sorted(a)))


def selection_sort(rng):
    n = rng.randint(1, 14); a = rand_list(rng, n, -500, 500)
    body = f"""
        LDM  R1, 0x800
        LDM  R7, {H(0x800 + n - 1)}
ss_o:   CMP  R1, R7
        JZ   ss_d
        MOV  R2, R1
        MOV  R3, R1
ss_i:   INC  R3
        LDD  R4, 0x0(R3)
        LDD  R5, 0x0(R2)
        SUB  R6, R4, R5
        JN   ss_nm
        JMP  ss_ck
ss_nm:  MOV  R2, R3
ss_ck:  CMP  R3, R7
        JZ   ss_sw
        JMP  ss_i
ss_sw:  LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        STD  R5, 0x0(R1)
        STD  R4, 0x0(R2)
        INC  R1
        JMP  ss_o
ss_d:
"""
    return K("Selection Sort", body, arr(0x800, a), [], arr(0x800, sorted(a)))


def fib_iter(rng):
    n = rng.randint(0, 47)
    body = f"""
        LDM  R1, 0x0
        LDM  R2, 0x1
        LDM  R3, {H(n)}
        LDM  R5, 0x900
        IADD R3, R3, 0x0
        JZ   fi_d
fi_l:   STD  R1, 0x0(R5)
        INC  R5
        ADD  R4, R1, R2
        MOV  R1, R2
        MOV  R2, R4
        IADD R3, R3, -0x1
        JZ   fi_d
        JMP  fi_l
fi_d:   OUT  R1
"""
    f = [0, 1]
    while len(f) <= n + 1:
        f.append(f[-1] + f[-2])
    return K("Fibonacci Number", body, {}, [f[n] & M32], arr(0x900, [x & M32 for x in f[:n]]))


def fib_rec(rng):
    n = rng.randint(0, 11)
    body = f"""
        LDM  R1, {H(n)}
        CALL fib
        OUT  R2
"""
    extra = """
fib:    LDM  R2, 0x2
        CMP  R1, R2
        JC   fib_b
        PUSH R1
        IADD R1, R1, -0x1
        CALL fib
        POP  R1
        PUSH R2
        PUSH R1
        IADD R1, R1, -0x2
        CALL fib
        POP  R1
        POP  R3
        ADD  R2, R2, R3
        RET
fib_b:  MOV  R2, R1
        RET
"""
    f = [0, 1]
    for _ in range(20):
        f.append(f[-1] + f[-2])
    return K("Fibonacci (recursive)", body, {}, [f[n]], extra=extra)


def factorial_iter(rng):
    n = rng.randint(0, 12)
    body = f"""
        LDM  R5, {H(n)}
        LDM  R6, 0x1
fa_l:   IADD R5, R5, 0x0
        JZ   fa_d
        MOV  R1, R6
        MOV  R2, R5
        CALL mul
        MOV  R6, R3
        IADD R5, R5, -0x1
        JMP  fa_l
fa_d:   OUT  R6
"""
    import math
    return K("Factorial", body, {}, [math.factorial(n) & M32], subs=["MUL"])


def factorial_rec(rng):
    n = rng.randint(0, 12)
    body = f"""
        LDM  R1, {H(n)}
        CALL fact
        OUT  R6
"""
    extra = """
fact:   IADD R1, R1, 0x0
        JZ   fact_b
        PUSH R1
        IADD R1, R1, -0x1
        CALL fact
        POP  R1
        PUSH R1
        MOV  R2, R1
        MOV  R1, R6
        CALL mul
        MOV  R6, R3
        POP  R1
        RET
fact_b: LDM  R6, 0x1
        RET
"""
    import math
    return K("Factorial (recursive)", body, {}, [math.factorial(n) & M32], subs=["MUL"], extra=extra)


def gcd_sub(rng):
    import math
    g = rng.randint(1, 40); a = g * rng.randint(1, 30); b = g * rng.randint(1, 30)
    body = f"""
        LDM  R1, {H(a)}
        LDM  R2, {H(b)}
gs_l:   CMP  R1, R2
        JZ   gs_d
        JC   gs_lt
        SUB  R1, R1, R2
        JMP  gs_l
gs_lt:  SUB  R2, R2, R1
        JMP  gs_l
gs_d:   OUT  R1
"""
    return K("GCD (subtraction)", body, {}, [math.gcd(a, b)])


def gcd_mod(rng):
    import math
    a = rng.randint(1, 60000); b = rng.randint(1, 60000)
    body = f"""
        LDD  R6, 0x800(R0)
        LDD  R7, 0x801(R0)
gm_l:   IADD R7, R7, 0x0
        JZ   gm_d
        MOV  R1, R6
        MOV  R2, R7
        CALL div
        MOV  R6, R7
        MOV  R7, R4
        JMP  gm_l
gm_d:   OUT  R6
"""
    return K("GCD (Euclid)", body, {0x800: a, 0x801: b}, [math.gcd(a, b)], subs=["DIV"])


def lcm(rng):
    import math
    a = rng.randint(1, 300); b = rng.randint(1, 300)
    body = f"""
        LDD  R6, 0x800(R0)
        LDD  R7, 0x801(R0)
lc_l:   IADD R7, R7, 0x0
        JZ   lc_g
        MOV  R1, R6
        MOV  R2, R7
        CALL div
        MOV  R6, R7
        MOV  R7, R4
        JMP  lc_l
lc_g:   LDD  R1, 0x800(R0)
        MOV  R2, R6
        CALL div
        MOV  R1, R3
        LDD  R2, 0x801(R0)
        CALL mul
        OUT  R3
"""
    return K("LCM", body, {0x800: a, 0x801: b}, [a * b // math.gcd(a, b)], subs=["DIV", "MUL"])


def power_loop(rng):
    a = rng.randint(0, 9); e = rng.randint(0, 9)
    body = f"""
        LDM  R5, {H(e)}
        LDM  R6, 0x1
pw_l:   IADD R5, R5, 0x0
        JZ   pw_d
        MOV  R1, R6
        LDM  R2, {H(a)}
        CALL mul
        MOV  R6, R3
        IADD R5, R5, -0x1
        JMP  pw_l
pw_d:   OUT  R6
"""
    return K("Power (repeated multiply)", body, {}, [pow(a, e) & M32], subs=["MUL"])


def fast_pow(rng):
    a = rng.randint(0, 50000); e = rng.randint(0, 40)
    body = f"""
        LDD  R7, 0x800(R0)
        LDM  R5, {H(e)}
        LDM  R6, 0x1
fp_l:   IADD R5, R5, 0x0
        JZ   fp_d
        LDM  R1, 0x1
        AND  R1, R5, R1
        JZ   fp_sq
        MOV  R1, R6
        MOV  R2, R7
        CALL mul
        MOV  R6, R3
fp_sq:  MOV  R1, R7
        MOV  R2, R7
        CALL mul
        MOV  R7, R3
        SHR  R5, 0x1
        JMP  fp_l
fp_d:   OUT  R6
"""
    return K("Fast Exponentiation", body, {0x800: a}, [pow(a, e, 1 << 32)], subs=["MUL"])


def is_prime(rng):
    n = rng.choice([rng.randint(0, 400), rng.choice([2, 3, 97, 101, 211, 223, 397, 389, 361, 289, 1, 0, 4])])
    body = f"""
        LDM  R6, {H(n)}
        LDM  R7, 0x2
        LDM  R1, 0x2
        CMP  R6, R1
        JC   ip_np
ip_l:   MOV  R1, R7
        MOV  R2, R7
        CALL mul
        CMP  R6, R3
        JC   ip_p
        MOV  R1, R6
        MOV  R2, R7
        CALL div
        IADD R4, R4, 0x0
        JZ   ip_np
        INC  R7
        JMP  ip_l
ip_p:   LDM  R1, 0x1
        OUT  R1
        JMP  ip_e
ip_np:  LDM  R1, 0x0
        OUT  R1
ip_e:
"""
    pr = n >= 2 and all(n % d for d in range(2, int(n ** 0.5) + 1))
    return K("Prime Check", body, {}, [int(pr)], subs=["MUL", "DIV"])


def sieve(rng):
    N = rng.randint(2, 80)
    body = f"""
        LDM  R7, {H(N)}
        LDM  R1, 0x2
        LDM  R6, 0x0
sv_o:   CMP  R7, R1
        JC   sv_d
        LDD  R3, 0x900(R1)
        IADD R3, R3, 0x0
        JZ   sv_pr
        JMP  sv_nx
sv_pr:  INC  R6
        STD  R1, 0x9FF(R6)
        ADD  R2, R1, R1
sv_j:   CMP  R7, R2
        JC   sv_nx
        LDM  R4, 0x1
        STD  R4, 0x900(R2)
        ADD  R2, R2, R1
        JMP  sv_j
sv_nx:  INC  R1
        JMP  sv_o
sv_d:   OUT  R6
"""
    primes = [p for p in range(2, N + 1) if all(p % d for d in range(2, int(p ** 0.5) + 1))]
    mem = arr(0xA00, primes)
    for i in range(2, N + 1):
        mem[0x900 + i] = 0 if i in primes else 1
    return K("Sieve of Eratosthenes", body, {}, [len(primes)], mem)


def popcount(rng):
    x = rng.getrandbits(32)
    body = """
        LDD  R1, 0x800(R0)
        LDM  R3, 0x0
pc_l:   IADD R1, R1, 0x0
        JZ   pc_d
        SHR  R1, 0x1
        JC   pc_1
        JMP  pc_l
pc_1:   INC  R3
        JMP  pc_l
pc_d:   OUT  R3
"""
    return K("Number of 1 Bits", body, {0x800: x}, [bin(x).count("1")])


def reverse_bits(rng):
    x = rng.getrandbits(32)
    body = """
        LDD  R1, 0x800(R0)
        LDM  R2, 0x0
        LDM  R4, 0x20
rb_l:   SHL  R2, 0x1
        SHR  R1, 0x1
        JC   rb_1
        JMP  rb_n
rb_1:   INC  R2
rb_n:   IADD R4, R4, -0x1
        JZ   rb_d
        JMP  rb_l
rb_d:   OUT  R2
"""
    return K("Reverse Bits", body, {0x800: x}, [int(f"{x:032b}"[::-1], 2)])


def power_of_two(rng):
    n = rng.randint(1, 12)
    vals = [rng.choice([0, 1, 2, 3, 64, 96, 1 << rng.randint(0, 31), rng.getrandbits(32)]) for _ in range(n)]
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(n)}
p2_l:   LDD  R1, 0x0(R6)
        IADD R1, R1, 0x0
        JZ   p2_no
        IADD R2, R1, -0x1
        AND  R3, R1, R2
        JZ   p2_y
p2_no:  LDM  R4, 0x0
        JMP  p2_o
p2_y:   LDM  R4, 0x1
p2_o:   OUT  R4
        INC  R6
        IADD R7, R7, -0x1
        JZ   p2_d
        JMP  p2_l
p2_d:
"""
    return K("Power of Two", body, arr(0x800, vals), [int(v != 0 and v & (v - 1) == 0) for v in vals])


def collatz(rng):
    n = rng.randint(1, 700)
    body = f"""
        LDM  R1, {H(n)}
        LDM  R2, 0x0
        LDM  R6, 0x1
cz_l:   CMP  R1, R6
        JZ   cz_d
        AND  R3, R1, R6
        JZ   cz_ev
        ADD  R4, R1, R1
        ADD  R1, R4, R1
        INC  R1
        JMP  cz_s
cz_ev:  SHR  R1, 0x1
cz_s:   INC  R2
        JMP  cz_l
cz_d:   OUT  R2
"""
    s, x = 0, n
    while x != 1:
        x = x // 2 if x % 2 == 0 else 3 * x + 1; s += 1
    return K("Collatz Steps", body, {}, [s])


def digit_sum(rng):
    n = rng.randint(0, 99999)
    body = """
        LDD  R6, 0x800(R0)
        LDM  R7, 0x0
ds_l:   IADD R6, R6, 0x0
        JZ   ds_d
        MOV  R1, R6
        LDM  R2, 0xA
        CALL div
        ADD  R7, R7, R4
        MOV  R6, R3
        JMP  ds_l
ds_d:   OUT  R7
"""
    return K("Digit Sum", body, {0x800: n}, [sum(map(int, str(n)))], subs=["DIV"])


def reverse_number(rng):
    n = rng.choice([rng.randint(0, 99999), 12321, 4554, 1001, 7, 120])
    body = """
        LDD  R6, 0x800(R0)
        LDM  R7, 0x0
rn_l:   IADD R6, R6, 0x0
        JZ   rn_d
        MOV  R1, R6
        LDM  R2, 0xA
        CALL div
        MOV  R1, R7
        SHL  R1, 0x3
        MOV  R2, R7
        SHL  R2, 0x1
        ADD  R7, R1, R2
        ADD  R7, R7, R4
        MOV  R6, R3
        JMP  rn_l
rn_d:   OUT  R7
        LDD  R1, 0x800(R0)
        CMP  R1, R7
        JZ   rn_p
        LDM  R2, 0x0
        JMP  rn_o
rn_p:   LDM  R2, 0x1
rn_o:   OUT  R2
"""
    r = int(str(n)[::-1])
    return K("Reverse Integer / Palindrome Number", body, {0x800: n}, [r, int(r == n)], subs=["DIV"])


def isqrt(rng):
    n = rng.randint(0, 20000)
    body = """
        LDD  R1, 0x800(R0)
        LDM  R2, 0x0
        LDM  R3, 0x1
        LDM  R4, 0x0
sq_l:   ADD  R5, R2, R3
        CMP  R1, R5
        JC   sq_d
        MOV  R2, R5
        IADD R3, R3, 0x2
        INC  R4
        JMP  sq_l
sq_d:   OUT  R4
"""
    import math
    return K("Integer Square Root", body, {0x800: n}, [math.isqrt(n)])


def triangular(rng):
    n = rng.randint(0, 300)
    body = f"""
        LDM  R1, {H(n)}
        LDM  R2, 0x0
        MOV  R3, R1
tr_l:   IADD R3, R3, 0x0
        JZ   tr_f
        ADD  R2, R2, R3
        IADD R3, R3, -0x1
        JMP  tr_l
tr_f:   OUT  R2
        MOV  R1, R1
        IADD R2, R1, 0x1
        CALL mul
        SHR  R3, 0x1
        OUT  R3
"""
    t = n * (n + 1) // 2
    return K("Sum 1..N (loop and formula)", body, {}, [t, t], subs=["MUL"])


def prefix_sums(rng):
    n = rng.randint(1, 25); a = rand_list(rng, n, -100, 100)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n - 1)}
        LDD  R3, 0x0(R1)
ps_l:   IADD R2, R2, 0x0
        JZ   ps_d
        INC  R1
        LDD  R4, 0x0(R1)
        ADD  R3, R3, R4
        STD  R3, 0x0(R1)
        IADD R2, R2, -0x1
        JMP  ps_l
ps_d:   OUT  R3
"""
    p, s = [], 0
    for x in a:
        s += x; p.append(s & M32)
    return K("Running Sum of Array", body, arr(0x800, a), [p[-1]], arr(0x800, p))


def kadane(rng):
    n = rng.randint(1, 25); a = rand_list(rng, n, -50, 50)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDD  R3, 0x0(R1)
        MOV  R4, R3
kd_l:   IADD R2, R2, -0x1
        JZ   kd_d
        INC  R1
        LDD  R5, 0x0(R1)
        ADD  R6, R4, R5
        IADD R7, R4, 0x0
        JN   kd_tx
        MOV  R4, R6
        JMP  kd_b
kd_tx:  MOV  R4, R5
kd_b:   SUB  R7, R3, R4
        JN   kd_nb
        JMP  kd_l
kd_nb:  MOV  R3, R4
        JMP  kd_l
kd_d:   OUT  R3
"""
    best = cur = a[0]
    for x in a[1:]:
        cur = x if cur < 0 else cur + x
        best = max(best, cur)
    return K("Maximum Subarray (Kadane)", body, arr(0x800, a), [best & M32])


def two_sum(rng):
    n = rng.randint(2, 14); a = rand_list(rng, n, -50, 50)
    if rng.random() < 0.8:
        i, j = sorted(rng.sample(range(n), 2)); t = a[i] + a[j]
    else:
        t = 999
    body = f"""
        LDM  R1, 0x0
        LDM  R7, {H(n)}
t2_i:   IADD R2, R1, 0x1
t2_j:   CMP  R2, R7
        JZ   t2_ni
        LDD  R3, 0x800(R1)
        LDD  R4, 0x800(R2)
        ADD  R5, R3, R4
        LDD  R6, 0x8F0(R0)
        CMP  R5, R6
        JZ   t2_f
        INC  R2
        JMP  t2_j
t2_ni:  INC  R1
        IADD R6, R1, 0x1
        CMP  R6, R7
        JZ   t2_nf
        JMP  t2_i
t2_nf:  LDM  R1, 0xFFFF
        MOV  R2, R1
t2_f:   OUT  R1
        OUT  R2
"""
    res = (M32, M32)
    for x in range(n):
        for y in range(x + 1, n):
            if a[x] + a[y] == t:
                res = (x, y); break
        else:
            continue
        break
    d = arr(0x800, a); d[0x8F0] = t & M32
    return K("Two Sum", body, d, list(res))


def majority(rng):
    n = rng.randint(1, 25); m = rng.randint(-9, 9)
    k = n // 2 + 1
    a = [m] * k + rand_list(rng, n - k, -9, 9)
    rng.shuffle(a)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x0
        LDM  R4, 0x0
mj_l:   LDD  R5, 0x0(R1)
        IADD R4, R4, 0x0
        JZ   mj_nc
        CMP  R5, R3
        JZ   mj_sm
        IADD R4, R4, -0x1
        JMP  mj_nx
mj_nc:  MOV  R3, R5
        LDM  R4, 0x1
        JMP  mj_nx
mj_sm:  INC  R4
mj_nx:  INC  R1
        IADD R2, R2, -0x1
        JZ   mj_d
        JMP  mj_l
mj_d:   OUT  R3
"""
    return K("Majority Element", body, arr(0x800, a), [m & M32])


def move_zeros(rng):
    n = rng.randint(1, 20); a = [0 if rng.random() < 0.4 else rng.randint(-99, 99) for _ in range(n)]
    body = f"""
        LDM  R1, 0x800
        LDM  R2, 0x800
        LDM  R3, {H(n)}
mz_l:   LDD  R4, 0x0(R1)
        IADD R4, R4, 0x0
        JZ   mz_z
        STD  R4, 0x0(R2)
        INC  R2
mz_z:   INC  R1
        IADD R3, R3, -0x1
        JZ   mz_f
        JMP  mz_l
mz_f:   LDM  R5, {H(0x800 + n)}
mz_fl:  CMP  R2, R5
        JZ   mz_d
        STD  R0, 0x0(R2)
        INC  R2
        JMP  mz_fl
mz_d:
"""
    r = [x for x in a if x] + [0] * a.count(0)
    return K("Move Zeroes", body, arr(0x800, a), [], arr(0x800, r))


def remove_dups(rng):
    n = rng.randint(1, 20); a = sorted(rand_list(rng, n, 0, 12))
    body = f"""
        LDM  R1, 0x801
        LDM  R2, 0x800
        LDM  R3, {H(n - 1)}
rd_l:   IADD R3, R3, 0x0
        JZ   rd_d
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        CMP  R4, R5
        JZ   rd_sk
        INC  R2
        STD  R4, 0x0(R2)
rd_sk:  INC  R1
        IADD R3, R3, -0x1
        JMP  rd_l
rd_d:   IADD R6, R2, -0x7FF
        OUT  R6
"""
    u = sorted(set(a))
    r = u + a[len(u):]
    return K("Remove Duplicates from Sorted Array", body, arr(0x800, a), [len(u)], arr(0x800, r))


def merge_sorted(rng):
    n = rng.randint(0, 10); m = rng.randint(0, 10)
    if n + m == 0:
        n = 1
    a = sorted(rand_list(rng, n, -50, 50)); b = sorted(rand_list(rng, m, -50, 50))
    body = f"""
        LDM  R1, 0x800
        LDM  R2, 0x880
        LDM  R3, 0x900
        LDM  R6, {H(0x800 + n)}
        LDM  R7, {H(0x880 + m)}
mg_l:   CMP  R1, R6
        JZ   mg_rb
        CMP  R2, R7
        JZ   mg_ra
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        CMP  R5, R4
        JN   mg_tb
        STD  R4, 0x0(R3)
        INC  R1
        INC  R3
        JMP  mg_l
mg_tb:  STD  R5, 0x0(R3)
        INC  R2
        INC  R3
        JMP  mg_l
mg_ra:  CMP  R1, R6
        JZ   mg_d
        LDD  R4, 0x0(R1)
        STD  R4, 0x0(R3)
        INC  R1
        INC  R3
        JMP  mg_ra
mg_rb:  CMP  R2, R7
        JZ   mg_d
        LDD  R5, 0x0(R2)
        STD  R5, 0x0(R3)
        INC  R2
        INC  R3
        JMP  mg_rb
mg_d:
"""
    d = arr(0x800, a); d.update(arr(0x880, b))
    return K("Merge Sorted Arrays", body, d, [], arr(0x900, sorted(a + b)))


def balanced_parens(rng):
    def gen(depth):
        s = []
        for _ in range(rng.randint(1, 3)):
            k = rng.choice([1, 3, 5])
            s.append(k)
            if depth < 3 and rng.random() < 0.5:
                s += gen(depth + 1)
            s.append(k + 1)
        return s
    s = gen(0)
    if rng.random() < 0.5:                        # break it
        i = rng.randrange(len(s))
        s[i] = rng.randint(1, 6)
        if rng.random() < 0.3:
            s = s[:-1]
    body = """
        LDM  R1, 0x800
        LDM  R7, 0x0
bp_l:   LDD  R2, 0x0(R1)
        IADD R2, R2, 0x0
        JZ   bp_end
        LDM  R3, 0x1
        AND  R3, R2, R3
        JZ   bp_cl
        PUSH R2
        INC  R7
        JMP  bp_nx
bp_cl:  IADD R7, R7, 0x0
        JZ   bp_bad
        POP  R4
        IADD R7, R7, -0x1
        INC  R4
        CMP  R4, R2
        JZ   bp_nx
        JMP  bp_bad
bp_nx:  INC  R1
        JMP  bp_l
bp_end: IADD R7, R7, 0x0
        JZ   bp_ok
bp_bad: IADD R7, R7, 0x0
        JZ   bp_ub
        POP  R4
        IADD R7, R7, -0x1
        JMP  bp_bad
bp_ub:  LDM  R5, 0x0
        OUT  R5
        JMP  bp_e
bp_ok:  LDM  R5, 0x1
        OUT  R5
bp_e:
"""
    st, ok = [], True
    for c in s:
        if c % 2:
            st.append(c)
        else:
            if not st or st.pop() + 1 != c:
                ok = False; break
    ok = ok and not st
    return K("Valid Parentheses", body, arr(0x800, s + [0]), [int(ok)])


def hanoi(rng):
    n = rng.randint(1, 6)
    body = f"""
        LDM  R1, {H(n)}
        LDM  R2, 0x1
        LDM  R3, 0x3
        LDM  R4, 0x2
        LDM  R7, 0x900
        CALL hanoi
        IADD R6, R7, -0x900
        OUT  R6
"""
    extra = """
hanoi:  IADD R1, R1, 0x0
        JZ   han_r
        PUSH R1
        PUSH R2
        PUSH R3
        PUSH R4
        IADD R1, R1, -0x1
        SWAP R3, R4
        CALL hanoi
        POP  R4
        POP  R3
        POP  R2
        POP  R1
        MOV  R5, R2
        SHL  R5, 0x4
        ADD  R5, R5, R3
        STD  R5, 0x0(R7)
        INC  R7
        PUSH R1
        PUSH R2
        PUSH R3
        PUSH R4
        IADD R1, R1, -0x1
        SWAP R2, R4
        CALL hanoi
        POP  R4
        POP  R3
        POP  R2
        POP  R1
han_r:  RET
"""
    moves = []

    def hn(k, f, t, v):
        if k == 0:
            return
        hn(k - 1, f, v, t); moves.append(f * 16 + t); hn(k - 1, v, t, f)
    hn(n, 1, 3, 2)
    return K("Tower of Hanoi", body, {}, [len(moves)], arr(0x900, moves), extra=extra)


def climb_stairs(rng):
    n = rng.randint(1, 40)
    body = f"""
        LDM  R1, 0x1
        STD  R1, 0x900(R0)
        STD  R1, 0x901(R0)
        LDM  R2, 0x902
        LDM  R3, {H(n - 1)}
cs_l:   IADD R3, R3, 0x0
        JZ   cs_d
        LDD  R4, -0x1(R2)
        LDD  R5, -0x2(R2)
        ADD  R6, R4, R5
        STD  R6, 0x0(R2)
        INC  R2
        IADD R3, R3, -0x1
        JMP  cs_l
cs_d:   LDD  R6, -0x1(R2)
        OUT  R6
"""
    dp = [1, 1]
    for _ in range(2, n + 1):
        dp.append(dp[-1] + dp[-2])
    return K("Climbing Stairs (DP)", body, {}, [dp[n]], arr(0x900, dp[:n + 1]))


def coin_change(rng):
    coins = sorted(rng.sample([1, 2, 3, 5, 7, 10, 25], rng.randint(1, 4)))
    A = rng.randint(1, 60)
    body = f"""
        LDM  R1, 0x1
        STD  R1, 0x900(R0)
        LDM  R6, 0x800
        LDM  R7, {H(len(coins))}
cc_c:   LDD  R2, 0x0(R6)
        MOV  R3, R2
cc_a:   LDM  R4, {H(A)}
        CMP  R4, R3
        JC   cc_nc
        SUB  R5, R3, R2
        LDD  R4, 0x900(R5)
        LDD  R5, 0x900(R3)
        ADD  R5, R5, R4
        STD  R5, 0x900(R3)
        INC  R3
        JMP  cc_a
cc_nc:  INC  R6
        IADD R7, R7, -0x1
        JZ   cc_d
        JMP  cc_c
cc_d:   LDM  R1, {H(A)}
        LDD  R2, 0x900(R1)
        OUT  R2
"""
    w = [1] + [0] * A
    for c in coins:
        for x in range(c, A + 1):
            w[x] += w[x - c]
    return K("Coin Change II (ways)", body, arr(0x800, coins), [w[A]], arr(0x900, w))


def lis(rng):
    n = rng.randint(1, 14); a = rand_list(rng, n, -30, 30)
    body = f"""
        LDM  R7, 0x0
        LDM  R1, 0x0
li_i:   LDM  R6, {H(n)}
        CMP  R1, R6
        JZ   li_d
        LDM  R3, 0x1
        LDD  R4, 0x800(R1)
        LDM  R2, 0x0
li_j:   CMP  R2, R1
        JZ   li_je
        LDD  R5, 0x800(R2)
        SUB  R5, R5, R4
        JN   li_c
        JMP  li_nj
li_c:   LDD  R5, 0x900(R2)
        INC  R5
        SUB  R6, R3, R5
        JN   li_up
        JMP  li_nj
li_up:  MOV  R3, R5
li_nj:  INC  R2
        JMP  li_j
li_je:  STD  R3, 0x900(R1)
        SUB  R6, R7, R3
        JN   li_ub
        JMP  li_ni
li_ub:  MOV  R7, R3
li_ni:  INC  R1
        JMP  li_i
li_d:   OUT  R7
"""
    L = [1] * n
    for i in range(n):
        for j in range(i):
            if a[j] < a[i]:
                L[i] = max(L[i], L[j] + 1)
    return K("Longest Increasing Subsequence", body, arr(0x800, a), [max(L)], arr(0x900, L))


def knapsack(rng):
    k = rng.randint(1, 5); W = rng.randint(1, 25)
    items = [(rng.randint(1, 10), rng.randint(1, 40)) for _ in range(k)]
    body = f"""
        LDM  R7, {H(k)}
        LDM  R6, 0x800
ks_it:  LDD  R1, 0x0(R6)
        LDD  R2, 0x1(R6)
        LDM  R3, {H(W)}
ks_w:   CMP  R3, R1
        JC   ks_ni
        SUB  R4, R3, R1
        LDD  R4, 0x900(R4)
        ADD  R4, R4, R2
        LDD  R5, 0x900(R3)
        CMP  R5, R4
        JC   ks_up
        JMP  ks_nw
ks_up:  STD  R4, 0x900(R3)
ks_nw:  IADD R3, R3, -0x1
        JMP  ks_w
ks_ni:  IADD R6, R6, 0x2
        IADD R7, R7, -0x1
        JZ   ks_d
        JMP  ks_it
ks_d:   LDM  R1, {H(W)}
        LDD  R2, 0x900(R1)
        OUT  R2
"""
    dp = [0] * (W + 1)
    for wt, v in items:
        for w in range(W, wt - 1, -1):
            dp[w] = max(dp[w], dp[w - wt] + v)
    d = {}
    for i, (wt, v) in enumerate(items):
        d[0x800 + 2 * i] = wt; d[0x801 + 2 * i] = v
    return K("0/1 Knapsack", body, d, [dp[W]], arr(0x900, dp))


def matrix_add(rng):
    n = rng.randint(1, 5)
    A = rand_list(rng, n * n, -99, 99); B = rand_list(rng, n * n, -99, 99)
    body = f"""
        LDM  R1, 0x0
        LDM  R7, {H(n * n)}
ma_l:   LDD  R2, 0x800(R1)
        LDD  R3, 0x840(R1)
        ADD  R4, R2, R3
        STD  R4, 0x880(R1)
        INC  R1
        CMP  R1, R7
        JZ   ma_d
        JMP  ma_l
ma_d:
"""
    d = arr(0x800, A); d.update(arr(0x840, B))
    return K("Matrix Addition", body, d, [], arr(0x880, [x + y for x, y in zip(A, B)]))


def matrix_mul(rng):
    n = rng.randint(1, 3)
    A = rand_list(rng, n * n, 0, 20); B = rand_list(rng, n * n, 0, 20)
    body = f"""
        LDM  R6, 0x0
        STD  R6, 0xC20(R0)
mm_i:   LDD  R6, 0xC20(R0)
        LDM  R7, {H(n)}
        CMP  R6, R7
        JZ   mm_dn
        LDM  R6, 0x0
        STD  R6, 0xC21(R0)
mm_j:   LDD  R6, 0xC21(R0)
        LDM  R7, {H(n)}
        CMP  R6, R7
        JZ   mm_ni
        LDM  R6, 0x0
        STD  R6, 0xC22(R0)
        STD  R6, 0xC23(R0)
mm_k:   LDD  R6, 0xC22(R0)
        LDM  R7, {H(n)}
        CMP  R6, R7
        JZ   mm_sj
        LDD  R1, 0xC20(R0)
        LDM  R2, {H(n)}
        CALL mul
        LDD  R6, 0xC22(R0)
        ADD  R3, R3, R6
        LDD  R5, 0x800(R3)
        LDD  R1, 0xC22(R0)
        LDM  R2, {H(n)}
        CALL mul
        LDD  R6, 0xC21(R0)
        ADD  R3, R3, R6
        LDD  R2, 0x840(R3)
        MOV  R1, R5
        CALL mul
        LDD  R6, 0xC23(R0)
        ADD  R6, R6, R3
        STD  R6, 0xC23(R0)
        LDD  R6, 0xC22(R0)
        INC  R6
        STD  R6, 0xC22(R0)
        JMP  mm_k
mm_sj:  LDD  R1, 0xC20(R0)
        LDM  R2, {H(n)}
        CALL mul
        LDD  R6, 0xC21(R0)
        ADD  R3, R3, R6
        LDD  R6, 0xC23(R0)
        STD  R6, 0x880(R3)
        LDD  R6, 0xC21(R0)
        INC  R6
        STD  R6, 0xC21(R0)
        JMP  mm_j
mm_ni:  LDD  R6, 0xC20(R0)
        INC  R6
        STD  R6, 0xC20(R0)
        JMP  mm_i
mm_dn:
"""
    C = [sum(A[i * n + k] * B[k * n + j] for k in range(n)) for i in range(n) for j in range(n)]
    d = arr(0x800, A); d.update(arr(0x840, B))
    return K("Matrix Multiplication", body, d, [], arr(0x880, C), subs=["MUL"])


def transpose(rng):
    n = rng.randint(1, 6); A = rand_list(rng, n * n, -99, 99)
    body = f"""
        LDM  R1, 0x800
        LDM  R6, 0x0
tp_i:   LDM  R7, {H(n)}
        CMP  R6, R7
        JZ   tp_d
        IADD R2, R6, 0x880
        LDM  R3, {H(n)}
tp_j:   LDD  R4, 0x0(R1)
        STD  R4, 0x0(R2)
        INC  R1
        IADD R2, R2, {H(n)}
        IADD R3, R3, -0x1
        JZ   tp_ni
        JMP  tp_j
tp_ni:  INC  R6
        JMP  tp_i
tp_d:
"""
    T = [A[j * n + i] for i in range(n) for j in range(n)]
    return K("Transpose Matrix", body, arr(0x800, A), [], arr(0x880, T))


def single_number(rng):
    k = rng.randint(0, 10)
    pairs = [rng.getrandbits(32) for _ in range(k)]
    x = rng.getrandbits(32)
    a = pairs + pairs + [x]; rng.shuffle(a)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(len(a))}
        LDM  R3, 0x0
sn_l:   LDD  R4, 0x0(R1)
        AND  R5, R3, R4
        SHL  R5, 0x1
        ADD  R6, R3, R4
        SUB  R3, R6, R5
        INC  R1
        IADD R2, R2, -0x1
        JZ   sn_d
        JMP  sn_l
sn_d:   OUT  R3
"""
    return K("Single Number (XOR)", body, arr(0x800, a), [x])


def hamming(rng):
    k = rng.randint(1, 8)
    pairs = [(rng.getrandbits(32), rng.getrandbits(32)) for _ in range(k)]
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(k)}
hd_p:   LDD  R1, 0x0(R6)
        LDD  R2, 0x1(R6)
        AND  R3, R1, R2
        SHL  R3, 0x1
        ADD  R4, R1, R2
        SUB  R1, R4, R3
        LDM  R3, 0x0
hd_l:   IADD R1, R1, 0x0
        JZ   hd_o
        SHR  R1, 0x1
        JC   hd_1
        JMP  hd_l
hd_1:   INC  R3
        JMP  hd_l
hd_o:   OUT  R3
        IADD R6, R6, 0x2
        IADD R7, R7, -0x1
        JZ   hd_d
        JMP  hd_p
hd_d:
"""
    d = {}
    for i, (x, y) in enumerate(pairs):
        d[0x800 + 2 * i] = x; d[0x801 + 2 * i] = y
    return K("Hamming Distance", body, d, [bin(x ^ y).count("1") for x, y in pairs])


def missing_number(rng):
    n = rng.randint(1, 30); miss = rng.randint(0, n)
    a = [x for x in range(n + 1) if x != miss]; rng.shuffle(a)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x0
mi_l:   LDD  R4, 0x0(R1)
        ADD  R3, R3, R4
        INC  R1
        IADD R2, R2, -0x1
        JZ   mi_e
        JMP  mi_l
mi_e:   LDM  R5, {H(n)}
        LDM  R6, 0x0
mi_s:   ADD  R6, R6, R5
        IADD R5, R5, -0x1
        JZ   mi_d
        JMP  mi_s
mi_d:   SUB  R7, R6, R3
        OUT  R7
"""
    return K("Missing Number", body, arr(0x800, a), [miss])


def stock(rng):
    n = rng.randint(1, 25); a = rand_list(rng, n, 1, 200)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDD  R3, 0x0(R1)
        LDM  R4, 0x0
st_l:   IADD R2, R2, -0x1
        JZ   st_d
        INC  R1
        LDD  R5, 0x0(R1)
        SUB  R6, R5, R3
        JN   st_nm
        SUB  R7, R4, R6
        JN   st_ub
        JMP  st_l
st_nm:  MOV  R3, R5
        JMP  st_l
st_ub:  MOV  R4, R6
        JMP  st_l
st_d:   OUT  R4
"""
    best, mn = 0, a[0]
    for p in a[1:]:
        if p < mn:
            mn = p
        else:
            best = max(best, p - mn)
    return K("Best Time to Buy and Sell Stock", body, arr(0x800, a), [best])


def rotate(rng):
    n = rng.randint(1, 20); k = rng.randint(0, n - 1); a = rand_list(rng, n, -99, 99)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(0x800 + n - 1)}
        CALL rev
        LDM  R1, 0x800
        LDM  R2, {H(0x800 + k - 1)}
        CALL rev
        LDM  R1, {H(0x800 + k)}
        LDM  R2, {H(0x800 + n - 1)}
        CALL rev
"""
    extra = """
rev:    SUB  R3, R2, R1
        JN   rev_d
        JZ   rev_d
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        SWAP R4, R5
        STD  R4, 0x0(R1)
        STD  R5, 0x0(R2)
        INC  R1
        IADD R2, R2, -0x1
        JMP  rev
rev_d:  RET
"""
    r = a[n - k:] + a[:n - k] if k else a[:]
    return K("Rotate Array", body, arr(0x800, a), [], arr(0x800, r), extra=extra)


def histogram(rng):
    n = rng.randint(1, 30); a = rand_list(rng, n, 0, 7)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
hg_l:   LDD  R3, 0x0(R1)
        LDD  R4, 0x900(R3)
        INC  R4
        STD  R4, 0x900(R3)
        INC  R1
        IADD R2, R2, -0x1
        JZ   hg_d
        JMP  hg_l
hg_d:
"""
    return K("Counting Histogram", body, arr(0x800, a), [], arr(0x900, [a.count(v) for v in range(8)]))


def gray_code(rng):
    b = rng.randint(1, 5)
    body = f"""
        LDM  R1, 0x0
        LDM  R7, {H(1 << b)}
gc_l:   MOV  R2, R1
        SHR  R2, 0x1
        AND  R3, R1, R2
        SHL  R3, 0x1
        ADD  R4, R1, R2
        SUB  R4, R4, R3
        STD  R4, 0x900(R1)
        INC  R1
        CMP  R1, R7
        JZ   gc_d
        JMP  gc_l
gc_d:
"""
    return K("Gray Code", body, {}, [], arr(0x900, [i ^ (i >> 1) for i in range(1 << b)]))


def inversions(rng):
    n = rng.randint(1, 14); a = rand_list(rng, n, -20, 20)
    body = f"""
        LDM  R7, 0x0
        LDM  R1, 0x0
iv_i:   LDM  R6, {H(n)}
        CMP  R1, R6
        JZ   iv_d
        IADD R2, R1, 0x1
iv_j:   CMP  R2, R6
        JZ   iv_ni
        LDD  R3, 0x800(R1)
        LDD  R4, 0x800(R2)
        SUB  R5, R4, R3
        JN   iv_c
        JMP  iv_nj
iv_c:   INC  R7
iv_nj:  INC  R2
        JMP  iv_j
iv_ni:  INC  R1
        JMP  iv_i
iv_d:   OUT  R7
"""
    c = sum(1 for i in range(n) for j in range(i + 1, n) if a[i] > a[j])
    return K("Count Inversions", body, arr(0x800, a), [c])


def second_largest(rng):
    n = rng.randint(2, 20); a = rng.sample(range(-200, 200), n)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R3, 0x8000
        LDM  R4, 0x8000
sl_l:   LDD  R5, 0x0(R1)
        SUB  R6, R3, R5
        JN   sl_nb
        SUB  R6, R4, R5
        JN   sl_n2
        JMP  sl_nx
sl_nb:  MOV  R4, R3
        MOV  R3, R5
        JMP  sl_nx
sl_n2:  MOV  R4, R5
sl_nx:  INC  R1
        IADD R2, R2, -0x1
        JZ   sl_d
        JMP  sl_l
sl_d:   OUT  R3
        OUT  R4
"""
    s = sorted(a)
    return K("Second Largest Element", body, arr(0x800, a), [s[-1] & M32, s[-2] & M32])


def caesar(rng):
    n = rng.randint(1, 25); s = rand_list(rng, n, 0, 25); k = rng.randint(0, 25)
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R6, 0x1A
ca_l:   LDD  R3, 0x0(R1)
        IADD R3, R3, {H(k)}
        CMP  R3, R6
        JC   ca_ok
        SUB  R3, R3, R6
ca_ok:  STD  R3, 0x0(R1)
        INC  R1
        IADD R2, R2, -0x1
        JZ   ca_d
        JMP  ca_l
ca_d:
"""
    return K("Caesar Cipher", body, arr(0x800, s), [], arr(0x800, [(c + k) % 26 for c in s]))


def strcmp(rng):
    n = rng.randint(0, 12)
    a = rand_list(rng, n, 1, 26)
    b = a[:] if rng.random() < 0.5 else rand_list(rng, rng.randint(0, 12), 1, 26)
    if b and rng.random() < 0.3:
        b[-1] = rng.randint(1, 26)
    body = """
        LDM  R1, 0x800
        LDM  R2, 0x880
        LDM  R7, 0x0
sc_ln:  LDD  R3, 0x0(R1)
        IADD R3, R3, 0x0
        JZ   sc_c
        INC  R7
        INC  R1
        JMP  sc_ln
sc_c:   OUT  R7
        LDM  R1, 0x800
sc_l:   LDD  R3, 0x0(R1)
        LDD  R4, 0x0(R2)
        CMP  R3, R4
        JZ   sc_eq
        LDM  R5, 0x1
        JMP  sc_o
sc_eq:  IADD R3, R3, 0x0
        JZ   sc_same
        INC  R1
        INC  R2
        JMP  sc_l
sc_same: LDM R5, 0x0
sc_o:   OUT  R5
"""
    d = arr(0x800, a + [0]); d.update(arr(0x880, b + [0]))
    return K("String Length / Compare", body, d, [len(a), int(a != b)])


def pascal(rng):
    n = rng.randint(0, 20)
    body = f"""
        LDM  R1, 0x1
        STD  R1, 0x900(R0)
        LDM  R1, 0x1
        LDM  R7, {H(n + 1)}
pa_i:   CMP  R1, R7
        JZ   pa_d
        MOV  R2, R1
pa_j:   IADD R2, R2, 0x0
        JZ   pa_ni
        LDD  R3, 0x900(R2)
        LDD  R4, 0x8FF(R2)
        ADD  R3, R3, R4
        STD  R3, 0x900(R2)
        IADD R2, R2, -0x1
        JMP  pa_j
pa_ni:  INC  R1
        JMP  pa_i
pa_d:
"""
    import math
    return K("Pascal's Triangle Row", body, {}, [], arr(0x900, [math.comb(n, i) for i in range(n + 1)]))


def gcd_array(rng):
    import math
    from functools import reduce
    g = rng.randint(1, 12); n = rng.randint(1, 8)
    a = [g * rng.randint(1, 20) for _ in range(n)]
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(n)}
        LDD  R1, 0x0(R6)
ga_l:   IADD R7, R7, -0x1
        JZ   ga_d
        INC  R6
        LDD  R2, 0x0(R6)
ga_g:   CMP  R1, R2
        JZ   ga_l
        JC   ga_lt
        SUB  R1, R1, R2
        JMP  ga_g
ga_lt:  SUB  R2, R2, R1
        JMP  ga_g
ga_d:   OUT  R1
"""
    return K("GCD of Array", body, arr(0x800, a), [reduce(math.gcd, a)])


# ---- Codeforces-style small problems ---------------------------------------
def watermelon(rng):
    n = rng.randint(1, 10); w = rand_list(rng, n, 1, 100)
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(n)}
        LDM  R5, 0x2
wm_l:   LDD  R1, 0x0(R6)
        LDM  R2, 0x1
        AND  R2, R1, R2
        JZ   wm_ev
        JMP  wm_no
wm_ev:  CMP  R5, R1
        JC   wm_y
wm_no:  LDM  R3, 0x0
        JMP  wm_o
wm_y:   LDM  R3, 0x1
wm_o:   OUT  R3
        INC  R6
        IADD R7, R7, -0x1
        JZ   wm_d
        JMP  wm_l
wm_d:
"""
    return K("CF 4A Watermelon", body, arr(0x800, w), [int(x % 2 == 0 and x > 2) for x in w])


def team(rng):
    n = rng.randint(1, 10); rows = [[rng.randint(0, 1) for _ in range(3)] for _ in range(n)]
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(n)}
        LDM  R5, 0x0
tm_l:   LDD  R1, 0x0(R6)
        LDD  R2, 0x1(R6)
        ADD  R1, R1, R2
        LDD  R2, 0x2(R6)
        ADD  R1, R1, R2
        LDM  R3, 0x2
        CMP  R1, R3
        JC   tm_n
        INC  R5
tm_n:   IADD R6, R6, 0x3
        IADD R7, R7, -0x1
        JZ   tm_d
        JMP  tm_l
tm_d:   OUT  R5
"""
    return K("CF 231A Team", body, arr(0x800, sum(rows, [])), [sum(1 for r in rows if sum(r) >= 2)])


def bitpp(rng):
    n = rng.randint(1, 20); ops = [rng.choice([1, 2]) for _ in range(n)]
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(n)}
        LDM  R1, 0x0
        LDM  R4, 0x1
bt_l:   LDD  R2, 0x0(R6)
        CMP  R2, R4
        JZ   bt_p
        IADD R1, R1, -0x1
        JMP  bt_n
bt_p:   INC  R1
bt_n:   INC  R6
        IADD R7, R7, -0x1
        JZ   bt_d
        JMP  bt_l
bt_d:   OUT  R1
"""
    return K("CF 282A Bit++", body, arr(0x800, ops), [sum(1 if o == 1 else -1 for o in ops) & M32])


def domino(rng):
    m = rng.randint(1, 16); n = rng.randint(1, 16)
    body = f"""
        LDM  R1, {H(m)}
        LDM  R2, {H(n)}
        CALL mul
        SHR  R3, 0x1
        OUT  R3
"""
    return K("CF 50A Domino Piling", body, {}, [m * n // 2], subs=["MUL"])


def twins(rng):
    n = rng.randint(1, 12); a = rand_list(rng, n, 1, 100)
    body = f"""
        LDM  R6, {H(n - 1)}
        IADD R6, R6, 0x0
        JZ   tw_s
tw_o:   LDM  R1, 0x800
        MOV  R2, R6
tw_i:   LDD  R3, 0x0(R1)
        LDD  R4, 0x1(R1)
        CMP  R3, R4
        JC   tw_sw
        JMP  tw_c
tw_sw:  STD  R4, 0x0(R1)
        STD  R3, 0x1(R1)
tw_c:   INC  R1
        IADD R2, R2, -0x1
        JZ   tw_oe
        JMP  tw_i
tw_oe:  IADD R6, R6, -0x1
        JZ   tw_s
        JMP  tw_o
tw_s:   LDM  R1, 0x800
        LDM  R2, {H(n)}
        LDM  R5, 0x0
tw_t:   LDD  R3, 0x0(R1)
        ADD  R5, R5, R3
        INC  R1
        IADD R2, R2, -0x1
        JZ   tw_g
        JMP  tw_t
tw_g:   LDM  R1, 0x800
        LDM  R4, 0x0
        LDM  R7, 0x0
tw_k:   LDD  R3, 0x0(R1)
        ADD  R4, R4, R3
        SUB  R5, R5, R3
        INC  R7
        INC  R1
        CMP  R5, R4
        JC   tw_d
        JMP  tw_k
tw_d:   OUT  R7
"""
    s = sorted(a, reverse=True); mine, rest, cnt = 0, sum(a), 0
    for x in s:
        mine += x; rest -= x; cnt += 1
        if mine > rest:
            break
    return K("CF 160A Twins", body, arr(0x800, a), [cnt], arr(0x800, s))


def stones(rng):
    n = rng.randint(1, 30); s = [rng.randint(1, 3) for _ in range(n)]
    body = f"""
        LDM  R1, 0x800
        LDM  R2, {H(n - 1)}
        LDM  R5, 0x0
sto_l:  IADD R2, R2, 0x0
        JZ   sto_d
        LDD  R3, 0x0(R1)
        LDD  R4, 0x1(R1)
        CMP  R3, R4
        JZ   sto_c
        JMP  sto_n
sto_c:  INC  R5
sto_n:  INC  R1
        IADD R2, R2, -0x1
        JMP  sto_l
sto_d:  OUT  R5
"""
    return K("CF 266A Stones on the Table", body, arr(0x800, s), [sum(1 for i in range(n - 1) if s[i] == s[i + 1])])


def young_physicist(rng):
    n = rng.randint(1, 8); v = [[rng.randint(-20, 20) for _ in range(3)] for _ in range(n)]
    if rng.random() < 0.5:
        v.append([-sum(x[i] for x in v) for i in range(3)])
    body = f"""
        LDM  R6, 0x800
        LDM  R7, {H(len(v))}
        LDM  R1, 0x0
        LDM  R2, 0x0
        LDM  R3, 0x0
yp_l:   LDD  R4, 0x0(R6)
        ADD  R1, R1, R4
        LDD  R4, 0x1(R6)
        ADD  R2, R2, R4
        LDD  R4, 0x2(R6)
        ADD  R3, R3, R4
        IADD R6, R6, 0x3
        IADD R7, R7, -0x1
        JZ   yp_c
        JMP  yp_l
yp_c:   IADD R1, R1, 0x0
        JZ   yp_2
        JMP  yp_n
yp_2:   IADD R2, R2, 0x0
        JZ   yp_3
        JMP  yp_n
yp_3:   IADD R3, R3, 0x0
        JZ   yp_y
yp_n:   LDM  R5, 0x0
        JMP  yp_o
yp_y:   LDM  R5, 0x1
yp_o:   OUT  R5
"""
    ok = all(sum(x[i] for x in v) == 0 for i in range(3))
    return K("CF 69A Young Physicist", body, arr(0x800, sum(v, [])), [int(ok)])


def bananas(rng):
    k = rng.randint(1, 50); n = rng.randint(0, 3000); w = rng.randint(1, 40)
    body = f"""
        LDM  R1, {H(w)}
        IADD R2, R1, 0x1
        CALL mul
        SHR  R3, 0x1
        MOV  R1, R3
        LDM  R2, {H(k)}
        CALL mul
        LDM  R5, {H(n)}
        SUB  R6, R3, R5
        JN   bn_z
        JMP  bn_o
bn_z:   LDM  R6, 0x0
bn_o:   OUT  R6
"""
    return K("CF 546A Soldier and Bananas", body, {}, [max(0, k * w * (w + 1) // 2 - n)], subs=["MUL"])


def elephant(rng):
    x = rng.randint(1, 100000)
    body = """
        LDD  R1, 0x800(R0)
        IADD R1, R1, 0x4
        LDM  R2, 0x5
        CALL div
        OUT  R3
"""
    return K("CF 617A Elephant", body, {0x800: x}, [(x + 4) // 5], subs=["DIV"])


def in_port_echo(rng):
    v = rng.getrandbits(31)
    body = """
        IN   R1
        OUT  R1
        IN   R2
        ADD  R3, R1, R2
        OUT  R3
        IN   R4
        STD  R4, 0xC00(R0)
        IN   R5
        SWAP R5, R1
        SUB  R6, R5, R1
        OUT  R6
"""
    return K("Read Input / Double It", body, {}, [v, (2 * v) & M32, 0], {0xC00: v}, in_val=v)


KERNELS = [
    sum_array, max_array, min_array, count_even, count_negative, linear_search,
    binary_search, reverse_array, bubble_sort, insertion_sort, selection_sort,
    fib_iter, fib_rec, factorial_iter, factorial_rec, gcd_sub, gcd_mod, lcm,
    power_loop, fast_pow, is_prime, sieve, popcount, reverse_bits, power_of_two,
    collatz, digit_sum, reverse_number, isqrt, triangular, prefix_sums, kadane,
    two_sum, majority, move_zeros, remove_dups, merge_sorted, balanced_parens,
    hanoi, climb_stairs, coin_change, lis, knapsack, matrix_add, matrix_mul,
    transpose, single_number, hamming, missing_number, stock, rotate, histogram,
    gray_code, inversions, second_largest, caesar, strcmp, pascal, gcd_array,
    watermelon, team, bitpp, domino, twins, stones, young_physicist, bananas,
    elephant, in_port_echo,
]
