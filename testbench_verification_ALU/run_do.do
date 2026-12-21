vlib work
vlog -sv +incdir+. alu.sv interface.sv tb_pkg.sv test.sv alu_tb_1.sv

vsim -c work.tb_top -do "run -all; quit -f"
