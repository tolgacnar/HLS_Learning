
set PATH=
call C:/AMDDesignTools/2025.2/Vivado/bin/xelab xil_defaultlib.apatb_home_alarm_system_top xil_defaultlib.glbl -Oenable_linking_all_libraries -prj home_alarm_system.prj -L smartconnect_v1_0 -L axi_protocol_checker_v1_1_12 -L axi_protocol_checker_v1_1_13 -L axis_protocol_checker_v1_1_11 -L axis_protocol_checker_v1_1_12 -L xil_defaultlib -L unisims_ver -L xpm  -L floating_point_v7_1_21 -L floating_point_v7_0_26 --lib "ieee_proposed=./ieee_proposed" -L uvm -relax -i ./svr -i ./axivip -i ./svtb -i ./file_agent -i ./home_alarm_system_subsystem  -s home_alarm_system 
call C:/AMDDesignTools/2025.2/Vivado/bin/xsim -testplusarg "UVM_VERBOSITY=UVM_NONE" -testplusarg "UVM_TESTNAME=home_alarm_system_test_lib" -testplusarg "UVM_TIMEOUT=20000000000000" --noieeewarnings home_alarm_system -tclbatch home_alarm_system.tcl 

