//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HOME_ALARM_SYSTEM_CONFIG__SV                        
    `define HOME_ALARM_SYSTEM_CONFIG__SV                    
                                                            
    class home_alarm_system_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_slide_switches_cfg;
        svr_pkg::svr_config port_leds_cfg;
        svr_pkg::svr_config port_sg_data_cfg;
        svr_pkg::svr_config port_sg_enable_cfg;

        `uvm_object_utils_begin(home_alarm_system_config)         
        `uvm_field_object(port_slide_switches_cfg, UVM_DEFAULT)
        `uvm_field_object(port_leds_cfg, UVM_DEFAULT)
        `uvm_field_object(port_sg_data_cfg, UVM_DEFAULT)
        `uvm_field_object(port_sg_enable_cfg, UVM_DEFAULT)
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "home_alarm_system_config");
            super.new(name);                                
            port_slide_switches_cfg = svr_pkg::svr_config::type_id::create("port_slide_switches_cfg");
            port_leds_cfg = svr_pkg::svr_config::type_id::create("port_leds_cfg");
            port_sg_data_cfg = svr_pkg::svr_config::type_id::create("port_sg_data_cfg");
            port_sg_enable_cfg = svr_pkg::svr_config::type_id::create("port_sg_enable_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
