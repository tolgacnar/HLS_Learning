set moduleName eightbit_adder
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 2
set C_modelName {eightbit_adder}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ a0 uint 1 regular  }
	{ a1 uint 1 regular  }
	{ a2 uint 1 regular  }
	{ a3 uint 1 regular  }
	{ a4 uint 1 regular  }
	{ a5 uint 1 regular  }
	{ a6 uint 1 regular  }
	{ a7 uint 1 regular  }
	{ b0 uint 1 regular  }
	{ b1 uint 1 regular  }
	{ b2 uint 1 regular  }
	{ b3 uint 1 regular  }
	{ b4 uint 1 regular  }
	{ b5 uint 1 regular  }
	{ b6 uint 1 regular  }
	{ b7 uint 1 regular  }
	{ d0 int 1 regular {pointer 1}  }
	{ d1 int 1 regular {pointer 1}  }
	{ d2 int 1 regular {pointer 1}  }
	{ d3 int 1 regular {pointer 1}  }
	{ d4 int 1 regular {pointer 1}  }
	{ d5 int 1 regular {pointer 1}  }
	{ d6 int 1 regular {pointer 1}  }
	{ d7 int 1 regular {pointer 1}  }
	{ cout int 1 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "a0", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a3", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a4", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a5", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a6", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "a7", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b0", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b3", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b4", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b5", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b6", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "b7", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "d0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d1", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d2", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d3", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d4", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d5", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d6", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "d7", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "cout", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 40
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ a0 sc_in sc_lv 1 signal 0 } 
	{ a1 sc_in sc_lv 1 signal 1 } 
	{ a2 sc_in sc_lv 1 signal 2 } 
	{ a3 sc_in sc_lv 1 signal 3 } 
	{ a4 sc_in sc_lv 1 signal 4 } 
	{ a5 sc_in sc_lv 1 signal 5 } 
	{ a6 sc_in sc_lv 1 signal 6 } 
	{ a7 sc_in sc_lv 1 signal 7 } 
	{ b0 sc_in sc_lv 1 signal 8 } 
	{ b1 sc_in sc_lv 1 signal 9 } 
	{ b2 sc_in sc_lv 1 signal 10 } 
	{ b3 sc_in sc_lv 1 signal 11 } 
	{ b4 sc_in sc_lv 1 signal 12 } 
	{ b5 sc_in sc_lv 1 signal 13 } 
	{ b6 sc_in sc_lv 1 signal 14 } 
	{ b7 sc_in sc_lv 1 signal 15 } 
	{ d0 sc_out sc_lv 1 signal 16 } 
	{ d0_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ d1 sc_out sc_lv 1 signal 17 } 
	{ d1_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ d2 sc_out sc_lv 1 signal 18 } 
	{ d2_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ d3 sc_out sc_lv 1 signal 19 } 
	{ d3_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ d4 sc_out sc_lv 1 signal 20 } 
	{ d4_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ d5 sc_out sc_lv 1 signal 21 } 
	{ d5_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ d6 sc_out sc_lv 1 signal 22 } 
	{ d6_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ d7 sc_out sc_lv 1 signal 23 } 
	{ d7_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ cout sc_out sc_lv 1 signal 24 } 
	{ cout_ap_vld sc_out sc_logic 1 outvld 24 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "a0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a0", "role": "default" }} , 
 	{ "name": "a1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a1", "role": "default" }} , 
 	{ "name": "a2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a2", "role": "default" }} , 
 	{ "name": "a3", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a3", "role": "default" }} , 
 	{ "name": "a4", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a4", "role": "default" }} , 
 	{ "name": "a5", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a5", "role": "default" }} , 
 	{ "name": "a6", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a6", "role": "default" }} , 
 	{ "name": "a7", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "a7", "role": "default" }} , 
 	{ "name": "b0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b0", "role": "default" }} , 
 	{ "name": "b1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b1", "role": "default" }} , 
 	{ "name": "b2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b2", "role": "default" }} , 
 	{ "name": "b3", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b3", "role": "default" }} , 
 	{ "name": "b4", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b4", "role": "default" }} , 
 	{ "name": "b5", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b5", "role": "default" }} , 
 	{ "name": "b6", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b6", "role": "default" }} , 
 	{ "name": "b7", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "b7", "role": "default" }} , 
 	{ "name": "d0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d0", "role": "default" }} , 
 	{ "name": "d0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d0", "role": "ap_vld" }} , 
 	{ "name": "d1", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d1", "role": "default" }} , 
 	{ "name": "d1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d1", "role": "ap_vld" }} , 
 	{ "name": "d2", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d2", "role": "default" }} , 
 	{ "name": "d2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d2", "role": "ap_vld" }} , 
 	{ "name": "d3", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d3", "role": "default" }} , 
 	{ "name": "d3_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d3", "role": "ap_vld" }} , 
 	{ "name": "d4", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d4", "role": "default" }} , 
 	{ "name": "d4_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d4", "role": "ap_vld" }} , 
 	{ "name": "d5", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d5", "role": "default" }} , 
 	{ "name": "d5_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d5", "role": "ap_vld" }} , 
 	{ "name": "d6", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d6", "role": "default" }} , 
 	{ "name": "d6_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d6", "role": "ap_vld" }} , 
 	{ "name": "d7", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "d7", "role": "default" }} , 
 	{ "name": "d7_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "d7", "role": "ap_vld" }} , 
 	{ "name": "cout", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "cout", "role": "default" }} , 
 	{ "name": "cout_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "cout", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
	eightbit_adder {
		a0 {Type I LastRead 0 FirstWrite -1}
		a1 {Type I LastRead 0 FirstWrite -1}
		a2 {Type I LastRead 1 FirstWrite -1}
		a3 {Type I LastRead 1 FirstWrite -1}
		a4 {Type I LastRead 1 FirstWrite -1}
		a5 {Type I LastRead 1 FirstWrite -1}
		a6 {Type I LastRead 1 FirstWrite -1}
		a7 {Type I LastRead 1 FirstWrite -1}
		b0 {Type I LastRead 0 FirstWrite -1}
		b1 {Type I LastRead 0 FirstWrite -1}
		b2 {Type I LastRead 1 FirstWrite -1}
		b3 {Type I LastRead 1 FirstWrite -1}
		b4 {Type I LastRead 1 FirstWrite -1}
		b5 {Type I LastRead 1 FirstWrite -1}
		b6 {Type I LastRead 1 FirstWrite -1}
		b7 {Type I LastRead 1 FirstWrite -1}
		d0 {Type O LastRead -1 FirstWrite 0}
		d1 {Type O LastRead -1 FirstWrite 0}
		d2 {Type O LastRead -1 FirstWrite 1}
		d3 {Type O LastRead -1 FirstWrite 1}
		d4 {Type O LastRead -1 FirstWrite 1}
		d5 {Type O LastRead -1 FirstWrite 1}
		d6 {Type O LastRead -1 FirstWrite 1}
		d7 {Type O LastRead -1 FirstWrite 1}
		cout {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "1", "Max" : "1"}
	, {"Name" : "Interval", "Min" : "2", "Max" : "2"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	a0 { ap_none {  { a0 in_data 0 1 } } }
	a1 { ap_none {  { a1 in_data 0 1 } } }
	a2 { ap_none {  { a2 in_data 0 1 } } }
	a3 { ap_none {  { a3 in_data 0 1 } } }
	a4 { ap_none {  { a4 in_data 0 1 } } }
	a5 { ap_none {  { a5 in_data 0 1 } } }
	a6 { ap_none {  { a6 in_data 0 1 } } }
	a7 { ap_none {  { a7 in_data 0 1 } } }
	b0 { ap_none {  { b0 in_data 0 1 } } }
	b1 { ap_none {  { b1 in_data 0 1 } } }
	b2 { ap_none {  { b2 in_data 0 1 } } }
	b3 { ap_none {  { b3 in_data 0 1 } } }
	b4 { ap_none {  { b4 in_data 0 1 } } }
	b5 { ap_none {  { b5 in_data 0 1 } } }
	b6 { ap_none {  { b6 in_data 0 1 } } }
	b7 { ap_none {  { b7 in_data 0 1 } } }
	d0 { ap_vld {  { d0 out_data 1 1 }  { d0_ap_vld out_vld 1 1 } } }
	d1 { ap_vld {  { d1 out_data 1 1 }  { d1_ap_vld out_vld 1 1 } } }
	d2 { ap_vld {  { d2 out_data 1 1 }  { d2_ap_vld out_vld 1 1 } } }
	d3 { ap_vld {  { d3 out_data 1 1 }  { d3_ap_vld out_vld 1 1 } } }
	d4 { ap_vld {  { d4 out_data 1 1 }  { d4_ap_vld out_vld 1 1 } } }
	d5 { ap_vld {  { d5 out_data 1 1 }  { d5_ap_vld out_vld 1 1 } } }
	d6 { ap_vld {  { d6 out_data 1 1 }  { d6_ap_vld out_vld 1 1 } } }
	d7 { ap_vld {  { d7 out_data 1 1 }  { d7_ap_vld out_vld 1 1 } } }
	cout { ap_vld {  { cout out_data 1 1 }  { cout_ap_vld out_vld 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
