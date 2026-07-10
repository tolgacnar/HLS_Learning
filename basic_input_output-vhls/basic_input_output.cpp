void basic_input_output(unsigned char inputs,unsigned char *outputs)
{
#pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=outputs
#pragma HLS INTERFACE mode=ap_none port=inputs
    
    


    *outputs=inputs;
}