//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_VIRTUAL_SEQUENCER__SV                        
    `define SINGLE_DIGIT_SEVEN_SEGMENT_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class single_digit_seven_segment_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(8) svr_port_digit_sqr;
        svr_slave_sequencer#(8) svr_port_code7segment_sqr;
        svr_slave_sequencer#(4) svr_port_anods_sqr;
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(single_digit_seven_segment_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
