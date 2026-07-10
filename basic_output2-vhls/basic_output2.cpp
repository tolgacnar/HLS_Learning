void basic_output2(unsigned int*o)
{
#pragma HLS INTERFACE mode=ap_none port=o
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
*o=0b00001111000011110000;
}
