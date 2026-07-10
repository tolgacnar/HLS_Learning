//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TRAFFIC_LIGHT_CONFIG__SV                        
    `define TRAFFIC_LIGHT_CONFIG__SV                    
                                                            
    class traffic_light_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_r_cfg;
        svr_pkg::svr_config port_l_cfg;
        svr_pkg::svr_config port_u_cfg;
        svr_pkg::svr_config port_d_cfg;
        svr_pkg::svr_config port_ew_cfg;
        svr_pkg::svr_config port_ns_cfg;

        `uvm_object_utils_begin(traffic_light_config)         
        `uvm_field_object(port_r_cfg, UVM_DEFAULT)
        `uvm_field_object(port_l_cfg, UVM_DEFAULT)
        `uvm_field_object(port_u_cfg, UVM_DEFAULT)
        `uvm_field_object(port_d_cfg, UVM_DEFAULT)
        `uvm_field_object(port_ew_cfg, UVM_DEFAULT)
        `uvm_field_object(port_ns_cfg, UVM_DEFAULT)
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "traffic_light_config");
            super.new(name);                                
            port_r_cfg = svr_pkg::svr_config::type_id::create("port_r_cfg");
            port_l_cfg = svr_pkg::svr_config::type_id::create("port_l_cfg");
            port_u_cfg = svr_pkg::svr_config::type_id::create("port_u_cfg");
            port_d_cfg = svr_pkg::svr_config::type_id::create("port_d_cfg");
            port_ew_cfg = svr_pkg::svr_config::type_id::create("port_ew_cfg");
            port_ns_cfg = svr_pkg::svr_config::type_id::create("port_ns_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
