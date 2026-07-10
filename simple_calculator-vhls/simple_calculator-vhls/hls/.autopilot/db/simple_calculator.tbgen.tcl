set moduleName simple_calculator
set isTopModule 1
set isCombinational 1
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_none
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 3
set C_modelName {simple_calculator}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ a int 5 regular  }
	{ b int 5 regular  }
	{ hex_dec uint 1 regular  }
	{ code int 4 regular  }
	{ select_digit int 4 regular  }
	{ leds int 16 regular {pointer 1}  }
	{ segment_data int 8 regular {pointer 1}  }
	{ segment_enable int 4 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "a", "interface" : "wire", "bitwidth" : 5, "direction" : "READONLY"} , 
 	{ "Name" : "b", "interface" : "wire", "bitwidth" : 5, "direction" : "READONLY"} , 
 	{ "Name" : "hex_dec", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "code", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "select_digit", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "leds", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "segment_data", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "segment_enable", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 9
set portList { 
	{ a sc_in sc_lv 5 signal 0 } 
	{ b sc_in sc_lv 5 signal 1 } 
	{ hex_dec sc_in sc_lv 1 signal 2 } 
	{ code sc_in sc_lv 4 signal 3 } 
	{ select_digit sc_in sc_lv 4 signal 4 } 
	{ leds sc_out sc_lv 16 signal 5 } 
	{ segment_data sc_out sc_lv 8 signal 6 } 
	{ segment_enable sc_out sc_lv 4 signal 7 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
}
set NewPortList {[ 
	{ "name": "a", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "a", "role": "default" }} , 
 	{ "name": "b", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "b", "role": "default" }} , 
 	{ "name": "hex_dec", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "hex_dec", "role": "default" }} , 
 	{ "name": "code", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "code", "role": "default" }} , 
 	{ "name": "select_digit", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "select_digit", "role": "default" }} , 
 	{ "name": "leds", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "leds", "role": "default" }} , 
 	{ "name": "segment_data", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "segment_data", "role": "default" }} , 
 	{ "name": "segment_enable", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "segment_enable", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	simple_calculator {
		a {Type I LastRead 0 FirstWrite -1}
		b {Type I LastRead 0 FirstWrite -1}
		hex_dec {Type I LastRead 0 FirstWrite -1}
		code {Type I LastRead 0 FirstWrite -1}
		select_digit {Type I LastRead 0 FirstWrite -1}
		leds {Type O LastRead -1 FirstWrite 0}
		segment_data {Type O LastRead -1 FirstWrite 0}
		segment_enable {Type O LastRead -1 FirstWrite 0}}
	div10 {
		r {Type I LastRead 0 FirstWrite -1}}
	div10 {
		r {Type I LastRead 0 FirstWrite -1}}
	div10 {
		r {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "0", "Max" : "0"}
	, {"Name" : "Interval", "Min" : "1", "Max" : "1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	a { ap_none {  { a in_data 0 5 } } }
	b { ap_none {  { b in_data 0 5 } } }
	hex_dec { ap_none {  { hex_dec in_data 0 1 } } }
	code { ap_none {  { code in_data 0 4 } } }
	select_digit { ap_none {  { select_digit in_data 0 4 } } }
	leds { ap_none {  { leds out_data 1 16 } } }
	segment_data { ap_none {  { segment_data out_data 1 8 } } }
	segment_enable { ap_none {  { segment_enable out_data 1 4 } } }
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
