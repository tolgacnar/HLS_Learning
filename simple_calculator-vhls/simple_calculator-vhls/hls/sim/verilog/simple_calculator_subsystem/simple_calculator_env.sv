//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SIMPLE_CALCULATOR_ENV__SV                                                                                   
    `define SIMPLE_CALCULATOR_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class simple_calculator_env extends uvm_env;                                                                          
                                                                                                                    
        simple_calculator_virtual_sequencer simple_calculator_virtual_sqr;                                                      
        simple_calculator_config simple_calculator_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(5) env_master_svr_a;
        svr_pkg::svr_env#(5) env_master_svr_b;
        svr_pkg::svr_env#(1) env_master_svr_hex_dec;
        svr_pkg::svr_env#(4) env_master_svr_code;
        svr_pkg::svr_env#(4) env_master_svr_select_digit;
        svr_pkg::svr_env#(16) env_slave_svr_leds;
        svr_pkg::svr_env#(8) env_slave_svr_segment_data;
        svr_pkg::svr_env#(4) env_slave_svr_segment_enable;
                                                                                                                    
        simple_calculator_reference_model   refm;                                                                         
                                                                                                                    
        simple_calculator_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(simple_calculator_env)                                                                 
        `uvm_field_object (env_master_svr_a,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_b,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_hex_dec,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_code,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_select_digit,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_leds,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_segment_data,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_segment_enable,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (simple_calculator_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (simple_calculator_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "simple_calculator_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void simple_calculator_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        simple_calculator_cfg = simple_calculator_config::type_id::create("simple_calculator_cfg", this);                           
                                                                                                                    
        simple_calculator_cfg.port_a_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_a  = svr_env#(5)::type_id::create("env_master_svr_a", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_a*", "cfg", simple_calculator_cfg.port_a_cfg);
        simple_calculator_cfg.port_a_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_a_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_a_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_a_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_b_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_b  = svr_env#(5)::type_id::create("env_master_svr_b", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_b*", "cfg", simple_calculator_cfg.port_b_cfg);
        simple_calculator_cfg.port_b_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_b_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_b_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_b_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_hex_dec_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_hex_dec  = svr_env#(1)::type_id::create("env_master_svr_hex_dec", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_hex_dec*", "cfg", simple_calculator_cfg.port_hex_dec_cfg);
        simple_calculator_cfg.port_hex_dec_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_hex_dec_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_hex_dec_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_hex_dec_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_code_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_code  = svr_env#(4)::type_id::create("env_master_svr_code", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_code*", "cfg", simple_calculator_cfg.port_code_cfg);
        simple_calculator_cfg.port_code_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_code_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_code_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_code_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_select_digit_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_select_digit  = svr_env#(4)::type_id::create("env_master_svr_select_digit", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_select_digit*", "cfg", simple_calculator_cfg.port_select_digit_cfg);
        simple_calculator_cfg.port_select_digit_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_select_digit_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_select_digit_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_select_digit_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_leds_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_leds  = svr_env#(16)::type_id::create("env_slave_svr_leds", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_leds*", "cfg", simple_calculator_cfg.port_leds_cfg);
        simple_calculator_cfg.port_leds_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_leds_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_leds_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_leds_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_segment_data_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_segment_data  = svr_env#(8)::type_id::create("env_slave_svr_segment_data", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_segment_data*", "cfg", simple_calculator_cfg.port_segment_data_cfg);
        simple_calculator_cfg.port_segment_data_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_segment_data_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_segment_data_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_segment_data_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_calculator_cfg.port_segment_enable_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_segment_enable  = svr_env#(4)::type_id::create("env_slave_svr_segment_enable", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_segment_enable*", "cfg", simple_calculator_cfg.port_segment_enable_cfg);
        simple_calculator_cfg.port_segment_enable_cfg.prt_type = svr_pkg::AP_NONE;
        simple_calculator_cfg.port_segment_enable_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_calculator_cfg.port_segment_enable_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_calculator_cfg.port_segment_enable_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = simple_calculator_reference_model::type_id::create("refm", this);


        uvm_config_db#(simple_calculator_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = simple_calculator_subsystem_monitor::type_id::create("subsys_mon", this);


        simple_calculator_virtual_sqr = simple_calculator_virtual_sequencer::type_id::create("simple_calculator_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void simple_calculator_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        simple_calculator_virtual_sqr.svr_port_a_sqr = env_master_svr_a.m_agt.sqr;
        env_master_svr_a.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_a_imp);
 
        simple_calculator_virtual_sqr.svr_port_b_sqr = env_master_svr_b.m_agt.sqr;
        env_master_svr_b.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_b_imp);
 
        simple_calculator_virtual_sqr.svr_port_hex_dec_sqr = env_master_svr_hex_dec.m_agt.sqr;
        env_master_svr_hex_dec.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_hex_dec_imp);
 
        simple_calculator_virtual_sqr.svr_port_code_sqr = env_master_svr_code.m_agt.sqr;
        env_master_svr_code.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_code_imp);
 
        simple_calculator_virtual_sqr.svr_port_select_digit_sqr = env_master_svr_select_digit.m_agt.sqr;
        env_master_svr_select_digit.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_select_digit_imp);
 
        simple_calculator_virtual_sqr.svr_port_leds_sqr = env_slave_svr_leds.s_agt.sqr;
        env_slave_svr_leds.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_leds_imp);
 
        simple_calculator_virtual_sqr.svr_port_segment_data_sqr = env_slave_svr_segment_data.s_agt.sqr;
        env_slave_svr_segment_data.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_segment_data_imp);
 
        simple_calculator_virtual_sqr.svr_port_segment_enable_sqr = env_slave_svr_segment_enable.s_agt.sqr;
        env_slave_svr_segment_enable.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_segment_enable_imp);
 
        refm.simple_calculator_cfg = simple_calculator_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task simple_calculator_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "simple_calculator_env is running", UVM_LOW)
    endtask


`endif
