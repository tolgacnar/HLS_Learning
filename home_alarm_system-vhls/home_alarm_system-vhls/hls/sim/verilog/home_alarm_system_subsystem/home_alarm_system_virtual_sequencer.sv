//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HOME_ALARM_SYSTEM_VIRTUAL_SEQUENCER__SV                        
    `define HOME_ALARM_SYSTEM_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class home_alarm_system_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(16) svr_port_slide_switches_sqr;
        svr_slave_sequencer#(16) svr_port_leds_sqr;
        svr_slave_sequencer#(8) svr_port_sg_data_sqr;
        svr_slave_sequencer#(4) svr_port_sg_enable_sqr;
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(home_alarm_system_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
