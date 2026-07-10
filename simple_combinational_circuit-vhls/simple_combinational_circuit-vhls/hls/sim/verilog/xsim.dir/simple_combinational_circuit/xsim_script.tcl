set_param project.enableReportConfiguration 0
load_feature core
current_fileset
xsim {simple_combinational_circuit} -testplusarg UVM_VERBOSITY=UVM_NONE -testplusarg UVM_TESTNAME=simple_combinational_circuit_test_lib -testplusarg UVM_TIMEOUT=20000000000000 -view {{simple_combinational_circuit_dataflow_ana.wcfg}} -tclbatch {simple_combinational_circuit.tcl} -protoinst {simple_combinational_circuit.protoinst}
