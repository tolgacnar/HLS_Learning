//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SIMPLE_CALCULATOR_CONFIG__SV                        
    `define SIMPLE_CALCULATOR_CONFIG__SV                    
                                                            
    class simple_calculator_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_a_cfg;
        svr_pkg::svr_config port_b_cfg;
        svr_pkg::svr_config port_hex_dec_cfg;
        svr_pkg::svr_config port_code_cfg;
        svr_pkg::svr_config port_select_digit_cfg;
        svr_pkg::svr_config port_leds_cfg;
        svr_pkg::svr_config port_segment_data_cfg;
        svr_pkg::svr_config port_segment_enable_cfg;

        `uvm_object_utils_begin(simple_calculator_config)         
        `uvm_field_object(port_a_cfg, UVM_DEFAULT)
        `uvm_field_object(port_b_cfg, UVM_DEFAULT)
        `uvm_field_object(port_hex_dec_cfg, UVM_DEFAULT)
        `uvm_field_object(port_code_cfg, UVM_DEFAULT)
        `uvm_field_object(port_select_digit_cfg, UVM_DEFAULT)
        `uvm_field_object(port_leds_cfg, UVM_DEFAULT)
        `uvm_field_object(port_segment_data_cfg, UVM_DEFAULT)
        `uvm_field_object(port_segment_enable_cfg, UVM_DEFAULT)
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "simple_calculator_config");
            super.new(name);                                
            port_a_cfg = svr_pkg::svr_config::type_id::create("port_a_cfg");
            port_b_cfg = svr_pkg::svr_config::type_id::create("port_b_cfg");
            port_hex_dec_cfg = svr_pkg::svr_config::type_id::create("port_hex_dec_cfg");
            port_code_cfg = svr_pkg::svr_config::type_id::create("port_code_cfg");
            port_select_digit_cfg = svr_pkg::svr_config::type_id::create("port_select_digit_cfg");
            port_leds_cfg = svr_pkg::svr_config::type_id::create("port_leds_cfg");
            port_segment_data_cfg = svr_pkg::svr_config::type_id::create("port_segment_data_cfg");
            port_segment_enable_cfg = svr_pkg::svr_config::type_id::create("port_segment_enable_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
