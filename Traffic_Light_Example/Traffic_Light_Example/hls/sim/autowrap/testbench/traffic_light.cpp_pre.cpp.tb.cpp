// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
# 1 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.cpp"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 432 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.cpp" 2
# 1 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.h" 1
# 2 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.cpp" 2

bool rule_1(bool r,bool l,bool u, bool d)
{
return r&&l;

}
bool rule_2(bool r,bool l,bool u, bool d)
{
 return (r^l)&& !(u&&d);

}
bool rule_3(bool r,bool l,bool u, bool d)
{
 return !(r&&l)&&(u&&d);

}
bool rule_4(bool r,bool l,bool u, bool d)
{
 return !(r||l)&&(u^d);

}
bool rule_5(bool r,bool l,bool u, bool d)
{
 return !(r||l)&&!(u||d);

}
# 36 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.cpp"
void traffic_light(bool r,bool l,bool u, bool d,bool *ew,bool *ns)
{
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=ns
#pragma HLS INTERFACE mode=ap_none port=ew
#pragma HLS INTERFACE mode=ap_none port=d
#pragma HLS INTERFACE mode=ap_none port=u
#pragma HLS INTERFACE mode=ap_none port=l
#pragma HLS INTERFACE mode=ap_none port=r

    bool ew_rule_1 = rule_1(r, l, u, d);
 bool ew_rule_2 = rule_2(r, l, u, d);
 bool ns_rule_3 = rule_3(r, l, u, d);
 bool ns_rule_4 = rule_4(r, l, u, d);
 bool ew_rule_5 = rule_5(r, l, u, d);

 *ew = ew_rule_1 || ew_rule_2 || ew_rule_5;

 *ns = ns_rule_3 || ns_rule_4;
}
#ifndef HLS_FASTSIM
#ifdef __cplusplus
extern "C"
#endif
void apatb_traffic_light_ir(bool, bool, bool, bool, bool *, bool *);
#ifdef __cplusplus
extern "C"
#endif
void traffic_light_hw_stub(bool r, bool l, bool u, bool d, bool *ew, bool *ns){
traffic_light(r, l, u, d, ew, ns);
return ;
}
#ifdef __cplusplus
extern "C"
#endif
void refine_signal_handler();
#ifdef __cplusplus
extern "C"
#endif
void apatb_traffic_light_sw(bool r, bool l, bool u, bool d, bool *ew, bool *ns){
refine_signal_handler();
apatb_traffic_light_ir(r, l, u, d, ew, ns);
return ;
}
#endif
# 55 "C:/Users/tolga/HLS_Learning/Traffic_Light_Example/traffic_light.cpp"

