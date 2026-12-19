# Compile the processor and the testbench into library "work".
# Run from ModelSim with the working directory set to Phase2/sim:
#   do compile.do

set rtl ../rtl_backup_original

if {[file exists work]} { vdel -lib work -all }
vlib work
vmap work work

# Building blocks
vcom -2008 $rtl/Alu.vhd
vcom -2008 $rtl/CCR_Reg.vhd
vcom -2008 $rtl/control_unit.vhd
vcom -2008 $rtl/Dynamic_predictor.vhd
vcom -2008 $rtl/forwarding_unit.vhd
vcom -2008 $rtl/Hazard_unit.vhd
vcom -2008 $rtl/memory.vhd
vcom -2008 $rtl/pc.vhd
vcom -2008 $rtl/reg_file.vhd
vcom -2008 $rtl/sp.vhd

# Pipeline registers (folder name has a space)
vcom -2008 "$rtl/pipeline registers/IF_ID.vhd"
vcom -2008 "$rtl/pipeline registers/ID_EX1.vhd"
vcom -2008 "$rtl/pipeline registers/EX1_EX2.vhd"
vcom -2008 "$rtl/pipeline registers/EX2_MEM.vhd"
vcom -2008 "$rtl/pipeline registers/MEM_WB.vhd"

# Stages, top module, testbench
vcom -2008 $rtl/stages/fetch_stage.vhd
vcom -2008 $rtl/stages/decode_stage.vhd
vcom -2008 $rtl/stages/ex1_stage.vhd
vcom -2008 $rtl/stages/ex2_stage.vhd
vcom -2008 $rtl/stages/mem_stage.vhd
vcom -2008 $rtl/stages/wb_stage.vhd
vcom -2008 $rtl/processor.vhd
vcom -2008 tb_processor.vhd
