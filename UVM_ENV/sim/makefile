RTL = ../rtl/*
INC = +incdir+../test +incdir+../agent +incdir+../env +incdir+../src 
COVOP = -coveropt 3 +cover +acc
SVTB = ../top/tb_top.sv
SVTB1 = ../top/multiplier_pkg.sv

work = work
#VSIMOPT= -vopt -sva -sv_seed random -l sim.log +UVM_OBJECTION_TRACE +UVM_TESTNAME=multiplier_test +UVM_VERBOSITY=UVM_MEDIUM
VSIMOPT= -vopt -sva -sv_seed random -l s.log work.tb_top
html:
	firefox covhtmlreport/pages/__frouteretop.htm

lib:
	vlib $(work)
	vmap work $(work)

sv_cmp: lib comp0
         
run_sim:
	vsim $(VSIMOPT) work.tb_top -c -do "run -all; quit"  
	vcover report -html mem_cov1

gui:
	vsim $(VSIMOPT) work.tb_top -coverage -do "run -all"  
	vcover report -html mem_cov1
	
comp0:
	vlog -work $(work) $(COVOP) $(RTL) $(INC) $(SVTB1) $(SVTB) 
comp1:
	vlog -work $(work) $(COVOP) $(RTL) $(INC) $(SVTB1) $(SVTB)

run_gui: clean lib comp0 gui

run_test: lib comp0
	vsim $(VSIMOPT) work.tb_top -coverage -c -do "run -all; quit"
	vcover report -html mem_cov1

print_topology:
	vsim $(VSIMOPT) work.tb_top -c -do "run 0; uvm_top.print_topology(); quit"


run_gui: clean lib comp0 gui

run_test1: lib comp1
	 vsim -l reset_sim.log work.tb_top +UVM_OBJECTION_TRACE +UVM_TESTNAME= +UVM_VERBOSITY=UVM_LOW 
	vcover report -html mem_cov1
run_test2: lib comp0
	vsim -c -l reset_sim.log work.tb_top +UVM_OBJECTION_TRACE +UVM_TESTNAME=multiplier_test +UVM_VERBOSITY=UVM_MEDIUM -do "run -all; quit"

	