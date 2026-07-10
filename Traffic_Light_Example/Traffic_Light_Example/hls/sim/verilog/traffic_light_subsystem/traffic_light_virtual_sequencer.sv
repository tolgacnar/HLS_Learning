//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TRAFFIC_LIGHT_VIRTUAL_SEQUENCER__SV                        
    `define TRAFFIC_LIGHT_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class traffic_light_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(1) svr_port_r_sqr;
        svr_master_sequencer#(1) svr_port_l_sqr;
        svr_master_sequencer#(1) svr_port_u_sqr;
        svr_master_sequencer#(1) svr_port_d_sqr;
        svr_slave_sequencer#(1) svr_port_ew_sqr;
        svr_slave_sequencer#(1) svr_port_ns_sqr;
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(traffic_light_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
