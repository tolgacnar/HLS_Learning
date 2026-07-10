#include "hls_design_meta.h"
const Port_Property HLS_Design_Meta::port_props[]={
	Port_Property("a", 5, hls_in, 0, "ap_none", "in_data", 1),
	Port_Property("b", 5, hls_in, 1, "ap_none", "in_data", 1),
	Port_Property("hex_dec", 1, hls_in, 2, "ap_none", "in_data", 1),
	Port_Property("code", 4, hls_in, 3, "ap_none", "in_data", 1),
	Port_Property("select_digit", 4, hls_in, 4, "ap_none", "in_data", 1),
	Port_Property("leds", 16, hls_out, 5, "ap_none", "out_data", 1),
	Port_Property("segment_data", 8, hls_out, 6, "ap_none", "out_data", 1),
	Port_Property("segment_enable", 4, hls_out, 7, "ap_none", "out_data", 1),
	Port_Property("ap_rst", 1, hls_in, -1, "", "", 1),
};
const char* HLS_Design_Meta::dut_name = "simple_calculator";
