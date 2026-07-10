
set PATH=
call C:/AMDDesignTools/2025.2/Vivado/bin/xelab xil_defaultlib.apatb_traffic_light_top xil_defaultlib.glbl -Oenable_linking_all_libraries -prj traffic_light.prj -L smartconnect_v1_0 -L axi_protocol_checker_v1_1_12 -L axi_protocol_checker_v1_1_13 -L axis_protocol_checker_v1_1_11 -L axis_protocol_checker_v1_1_12 -L xil_defaultlib -L unisims_ver -L xpm  -L floating_point_v7_1_21 -L floating_point_v7_0_26 --lib "ieee_proposed=./ieee_proposed" -L uvm -relax -i ./svr -i ./axivip -i ./svtb -i ./file_agent -i ./traffic_light_subsystem  -s traffic_light -debug all
call C:/AMDDesignTools/2025.2/Vivado/bin/xsim -testplusarg "UVM_VERBOSITY=UVM_NONE" -testplusarg "UVM_TESTNAME=traffic_light_test_lib" -testplusarg "UVM_TIMEOUT=20000000000000" --noieeewarnings traffic_light -tclbatch traffic_light.tcl -gui -view traffic_light_dataflow_ana.wcfg -protoinst traffic_light.protoinst

