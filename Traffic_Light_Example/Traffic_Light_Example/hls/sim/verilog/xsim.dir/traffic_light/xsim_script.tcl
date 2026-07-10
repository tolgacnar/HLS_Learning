set_param project.enableReportConfiguration 0
load_feature core
current_fileset
xsim {traffic_light} -testplusarg UVM_VERBOSITY=UVM_NONE -testplusarg UVM_TESTNAME=traffic_light_test_lib -testplusarg UVM_TIMEOUT=20000000000000 -view {{traffic_light_dataflow_ana.wcfg}} -tclbatch {traffic_light.tcl} -protoinst {traffic_light.protoinst}
