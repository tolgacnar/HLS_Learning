
set PATH=
call C:/AMDDesignTools/2025.2/Vivado/bin/xelab xil_defaultlib.apatb_single_digit_seven_segment_top xil_defaultlib.glbl -Oenable_linking_all_libraries -prj single_digit_seven_segment.prj -L smartconnect_v1_0 -L axi_protocol_checker_v1_1_12 -L axi_protocol_checker_v1_1_13 -L axis_protocol_checker_v1_1_11 -L axis_protocol_checker_v1_1_12 -L xil_defaultlib -L unisims_ver -L xpm  -L floating_point_v7_1_21 -L floating_point_v7_0_26 --lib "ieee_proposed=./ieee_proposed" -L uvm -relax -i ./svr -i ./axivip -i ./svtb -i ./file_agent -i ./single_digit_seven_segment_subsystem  -s single_digit_seven_segment 
call C:/AMDDesignTools/2025.2/Vivado/bin/xsim -testplusarg "UVM_VERBOSITY=UVM_NONE" -testplusarg "UVM_TESTNAME=single_digit_seven_segment_test_lib" -testplusarg "UVM_TIMEOUT=20000000000000" --noieeewarnings single_digit_seven_segment -tclbatch single_digit_seven_segment.tcl 

