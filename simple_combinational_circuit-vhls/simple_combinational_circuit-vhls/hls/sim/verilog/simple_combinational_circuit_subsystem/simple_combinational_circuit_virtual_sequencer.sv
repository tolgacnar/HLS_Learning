//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SIMPLE_COMBINATIONAL_CIRCUIT_VIRTUAL_SEQUENCER__SV                        
    `define SIMPLE_COMBINATIONAL_CIRCUIT_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class simple_combinational_circuit_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(1) svr_port_a_sqr;
        svr_master_sequencer#(1) svr_port_b_sqr;
        svr_master_sequencer#(1) svr_port_c_sqr;
        svr_slave_sequencer#(1) svr_port_d_sqr;
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(simple_combinational_circuit_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
