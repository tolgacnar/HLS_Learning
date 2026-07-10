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
