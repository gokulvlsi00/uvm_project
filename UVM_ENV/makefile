RTL = ../rtl/*
INC = +incdir+../test +incdir+../agent +incdir+../env  +incdir+../src 
COVOP = -coveropt 3 +cover +acc
SVTB =  ../top/tb_top.sv
SVTB1 = ../top/multiplier_pkg.sv
work = work
VSIMOPT= -vopt -sva -sv_seed random -l s.log work.tb_top



html:
	firefox covhtmlreport/pages/__frouteretop.htm

lib:
	vlib $(work)
	vmap work $(work)

sv_cmp: lib comp0
         
run_sim:
	vsim $(VSIMOPT) $(VSIMBATCH1)    
	vcover report -html mem_cov1

gui:
	vsim $(VSIMOPT) -coverage +UVM_OBJECTION_TRACE +UVM_TESTNAME=multiplier_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov1
	
comp0:
	vlog -work $(work) $(COVOP) $(DEF) $(TIME) $(RTL) $(INC) $(SVTB1) $(SVTB)

run_gui: clean lib comp0 gui

run_test: lib comp0
	vsim  $(VSIMBATCH1) -coverage -novopt -sva -sv_seed random -l reset_sim.log +UVM_OBJECTION_TRACE +UVM_TESTNAME=multiplier_test +UVM_VERBOSITY=UVM_LOW 
	vcover report -html mem_cov1

run_test1:
	vsim  $(VSIMBATCH2) -coverage -novopt -sva -sv_seed random -l 8bit_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov2

run_test2:
	vsim  $(VSIMBATCH3) -coverage -novopt -sva -sv_seed random -l 7bit_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov3

run_test3:
	vsim  $(VSIMBATCH4) -coverage -novopt -sva -sv_seed random -l 6bit_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov4

run_test4:
	vsim  $(VSIMBATCH5) -coverage -novopt -sva -sv_seed random -l 5bit_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov5	

run_test5:
	vsim  $(VSIMBATCH6) -coverage -novopt -sva -sv_seed random -l 8b_pe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_8bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov6	

run_test6:
	vsim  $(VSIMBATCH7) -coverage -novopt -sva -sv_seed random -l 8b_fe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_frame_bit_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov7	

run_test7:
	vsim  $(VSIMBATCH8) -coverage -novopt -sva -sv_seed random -l 8b_oe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_bit_ovr_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov8	

run_test8:
	vsim  $(VSIMBATCH9) -coverage -novopt -sva -sv_seed random -l 8b_be_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_bit_brk_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov9	

run_test9:
	vsim  $(VSIMBATCH10) -coverage -novopt -sva -sv_seed random -l 8b_tfe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_bit_tfe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov10	

run_test10:
	vsim  $(VSIMBATCH11) -coverage -novopt -sva -sv_seed random -l 8b_te_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_bit_te_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov11	

run_test11:
	vsim  $(VSIMBATCH12) -coverage -novopt -sva -sv_seed random -l 7b_pe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_pe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov12	

run_test12:
	vsim  $(VSIMBATCH13) -coverage -novopt -sva -sv_seed random -l 7b_fe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_fe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov13	

run_test13:
	vsim  $(VSIMBATCH14) -coverage -novopt -sva -sv_seed random -l 7b_oe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_oe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov14	

run_test14:
	vsim  $(VSIMBATCH15) -coverage -novopt -sva -sv_seed random -l 7b_be_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_be_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov15	

run_test15:
	vsim  $(VSIMBATCH16) -coverage -novopt -sva -sv_seed random -l 7b_tfe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_tfe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov16	

run_test16:
	vsim  $(VSIMBATCH17) -coverage -novopt -sva -sv_seed random -l 7b_te_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_7bit_te_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov17	

run_test17:
	vsim  $(VSIMBATCH18) -coverage -novopt -sva -sv_seed random -l 6b_pe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_pe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov18	

run_test18:
	vsim  $(VSIMBATCH19) -coverage -novopt -sva -sv_seed random -l 6b_fe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_fe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov19	

run_test19:
	vsim  $(VSIMBATCH20) -coverage -novopt -sva -sv_seed random -l 6b_oe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_oe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov20	

run_test20:
	vsim  $(VSIMBATCH21) -coverage -novopt -sva -sv_seed random -l 6b_be_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_be_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov21	

run_test21:
	vsim  $(VSIMBATCH22) -coverage -novopt -sva -sv_seed random -l 6b_tfe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_tfe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov22	

run_test22:
	vsim  $(VSIMBATCH23) -coverage -novopt -sva -sv_seed random -l 6b_te_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_6bit_te_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov23	

run_test23:
	vsim  $(VSIMBATCH24) -coverage -novopt -sva -sv_seed random -l 5b_pe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_pe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov24	

run_test24:
	vsim  $(VSIMBATCH25) -coverage -novopt -sva -sv_seed random -l 5b_fe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_fe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov25	

run_test25:
	vsim  $(VSIMBATCH26) -coverage -novopt -sva -sv_seed random -l 5b_oe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_oe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov26	

run_test26:
	vsim  $(VSIMBATCH27) -coverage -novopt -sva -sv_seed random -l 5b_be_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_be_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov27	

run_test27:
	vsim  $(VSIMBATCH28) -coverage -novopt -sva -sv_seed random -l 5b_tfe_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_tfe_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov28		

run_test28:
	vsim  $(VSIMBATCH29) -coverage -novopt -sva -sv_seed random -l 5b_te_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_5bit_te_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov29	

run_test29:
	vsim  $(VSIMBATCH30) -coverage -novopt -sva -sv_seed random -l 8b_prty_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_8bit_prty_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov30	

run_test30:
	vsim  $(VSIMBATCH31) -coverage -novopt -sva -sv_seed random -l 8b_cov_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_8bit_cov_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov31	

run_test31:
	vsim  $(VSIMBATCH32) -coverage -novopt -sva -sv_seed random -l 8b_cov1_sim.log work.uart_Vtop +UVM_OBJECTION_TRACE +UVM_TESTNAME=uart_8bit_cov1_test +UVM_VERBOSITY=UVM_MEDIUM 
	vcover report -html mem_cov32		


clean:
	del /Q	-rf modelsim.* transcript* *log* work vsim.wlf fcover* covhtml* mem_cov*
	clear
report:
	vcover merge mem_cover mem_cov1 mem_cov2 mem_cov3 mem_cov4 mem_cov5 mem_cov6 mem_cov7 mem_cov8 mem_cov9 mem_cov10 mem_cov11 mem_cov12 mem_cov13 mem_cov14 mem_cov15 mem_cov16 mem_cov17 mem_cov18 mem_cov19 mem_cov20 mem_cov21 mem_cov22 mem_cov23 mem_cov24 mem_cov25 mem_cov26 mem_cov27 mem_cov28 mem_cov29 mem_cov30 mem_cov31 mem_cov32
	vcover report -html mem_cover

regress: clean run_test run_test1 run_test2 run_test3 run_test4 run_test5 run_test6 run_test7 run_test8 run_test9 run_test10 run_test11 run_test12 run_test13 run_test14 run_test15 run_test16 run_test17 run_test18 run_test19 run_test20 run_test21 run_test22 run_test23 run_test24 run_test25 run_test26 run_test27 run_test28 run_test29 run_test30 run_test31 report html
