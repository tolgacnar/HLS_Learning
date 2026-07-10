//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_CONFIG__SV                        
    `define SINGLE_DIGIT_SEVEN_SEGMENT_CONFIG__SV                    
                                                            
    class single_digit_seven_segment_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_digit_cfg;
        svr_pkg::svr_config port_code7segment_cfg;
        svr_pkg::svr_config port_anods_cfg;

        `uvm_object_utils_begin(single_digit_seven_segment_config)         
        `uvm_field_object(port_digit_cfg, UVM_DEFAULT)
        `uvm_field_object(port_code7segment_cfg, UVM_DEFAULT)
        `uvm_field_object(port_anods_cfg, UVM_DEFAULT)
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "single_digit_seven_segment_config");
            super.new(name);                                
            port_digit_cfg = svr_pkg::svr_config::type_id::create("port_digit_cfg");
            port_code7segment_cfg = svr_pkg::svr_config::type_id::create("port_code7segment_cfg");
            port_anods_cfg = svr_pkg::svr_config::type_id::create("port_anods_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
