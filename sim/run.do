# Load a program into memory, simulate it and show the results.
# Run from ModelSim with the working directory set to Phase2/sim,
# after "do compile.do":
#
#   do run.do <mem file> [in_port] [int_cycle] [dynamic]
#
#   mem file   output of Assembler.py, e.g. ../tests/branch.mem
#   in_port    value on IN.PORT, hex, up to 7FFFFFFF    (default 0)
#   int_cycle  cycle after reset to raise INTR.IN,
#              decimal, 0 = never                       (default 0)
#   dynamic    1 = dynamic branch prediction build      (default 0)
#
# Examples:
#   do run.do ../tests/one_operand.mem 5
#   do run.do ../tests/interrupt.mem 0 60
#   do run.do ../tests/branch.mem 0 0 1

if {$argc < 1} {
    echo "usage: do run.do <mem file> \[in_port\] \[int_cycle\] \[dynamic\]"
    return
}
set memfile $1
set in_val   0
set int_cyc  0
set dyn      false
if {$argc >= 2} { set in_val  [expr 0x$2] }
if {$argc >= 3} { set int_cyc $3 }
if {$argc >= 4} { if {$4 == 1} { set dyn true } }

quit -sim
vsim -gDYNAMIC=$dyn -gIN_VALUE=$in_val -gINT_CYCLE=$int_cyc work.tb_processor

# Load the program into the memory
mem load -infile $memfile -format hex /tb_processor/dut/mem/ram/ram

# Waves
add wave -divider "Ports"
add wave /tb_processor/clk
add wave /tb_processor/reset
add wave /tb_processor/interrupt
add wave -radix hex /tb_processor/in_port
add wave -radix hex /tb_processor/out_port
add wave -divider "State"
add wave -radix hex /tb_processor/dut/pc
add wave -radix hex /tb_processor/dut/sp
add wave -radix bin /tb_processor/dut/ex1/ccr_q
add wave -radix hex -expand /tb_processor/dut/decode/rf/regs

run 3000 ns
wave zoom full

# Final state (compare with the "Expected" block at the top of the .asm file)
echo "------------------------------------------------------------"
echo "Program: $memfile   IN.PORT=[format %X $in_val]   INT_CYCLE=$int_cyc   DYNAMIC=$dyn"
for {set r 0} {$r < 8} {incr r} {
    echo "R$r = [examine -radix hex /tb_processor/dut/decode/rf/regs($r)]"
}
echo "PC = [examine -radix hex /tb_processor/dut/pc]   SP = [examine -radix hex /tb_processor/dut/sp]"
echo "Flags (C N Z) = [examine -radix bin /tb_processor/dut/ex1/ccr_q]"
echo "OUT.PORT = [examine -radix hex /tb_processor/out_port]"
echo "------------------------------------------------------------"
