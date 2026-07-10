// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
# 1 "C:/Users/tolga/HLS_Learning/simple_combinational_circuit-vhls/simple_combinational_circuit.cpp"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 432 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "C:/Users/tolga/HLS_Learning/simple_combinational_circuit-vhls/simple_combinational_circuit.cpp" 2
void simple_combinational_circuit(bool a,bool b , bool c, bool *d)
{
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=a
#pragma HLS INTERFACE mode=ap_none port=b
#pragma HLS INTERFACE mode=ap_none port=c
#pragma HLS INTERFACE mode=ap_none port=d



    *d=(a&&b)||(!c);
}
#ifndef HLS_FASTSIM
#ifdef __cplusplus
extern "C"
#endif
void apatb_simple_combinational_circuit_ir(bool, bool, bool, bool *);
#ifdef __cplusplus
extern "C"
#endif
void simple_combinational_circuit_hw_stub(bool a, bool b, bool c, bool *d){
simple_combinational_circuit(a, b, c, d);
return ;
}
#ifdef __cplusplus
extern "C"
#endif
void refine_signal_handler();
#ifdef __cplusplus
extern "C"
#endif
void apatb_simple_combinational_circuit_sw(bool a, bool b, bool c, bool *d){
refine_signal_handler();
apatb_simple_combinational_circuit_ir(a, b, c, d);
return ;
}
#endif
# 12 "C:/Users/tolga/HLS_Learning/simple_combinational_circuit-vhls/simple_combinational_circuit.cpp"

