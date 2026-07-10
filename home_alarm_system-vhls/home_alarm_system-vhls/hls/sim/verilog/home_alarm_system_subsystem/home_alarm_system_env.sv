//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HOME_ALARM_SYSTEM_ENV__SV                                                                                   
    `define HOME_ALARM_SYSTEM_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class home_alarm_system_env extends uvm_env;                                                                          
                                                                                                                    
        home_alarm_system_virtual_sequencer home_alarm_system_virtual_sqr;                                                      
        home_alarm_system_config home_alarm_system_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(16) env_master_svr_slide_switches;
        svr_pkg::svr_env#(16) env_slave_svr_leds;
        svr_pkg::svr_env#(8) env_slave_svr_sg_data;
        svr_pkg::svr_env#(4) env_slave_svr_sg_enable;
                                                                                                                    
        home_alarm_system_reference_model   refm;                                                                         
                                                                                                                    
        home_alarm_system_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(home_alarm_system_env)                                                                 
        `uvm_field_object (env_master_svr_slide_switches,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_leds,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_sg_data,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_sg_enable,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (home_alarm_system_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (home_alarm_system_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "home_alarm_system_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void home_alarm_system_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        home_alarm_system_cfg = home_alarm_system_config::type_id::create("home_alarm_system_cfg", this);                           
                                                                                                                    
        home_alarm_system_cfg.port_slide_switches_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_slide_switches  = svr_env#(16)::type_id::create("env_master_svr_slide_switches", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_slide_switches*", "cfg", home_alarm_system_cfg.port_slide_switches_cfg);
        home_alarm_system_cfg.port_slide_switches_cfg.prt_type = svr_pkg::AP_NONE;
        home_alarm_system_cfg.port_slide_switches_cfg.is_active = svr_pkg::SVR_ACTIVE;
        home_alarm_system_cfg.port_slide_switches_cfg.spec_cfg = svr_pkg::NORMAL;
        home_alarm_system_cfg.port_slide_switches_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        home_alarm_system_cfg.port_leds_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_leds  = svr_env#(16)::type_id::create("env_slave_svr_leds", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_leds*", "cfg", home_alarm_system_cfg.port_leds_cfg);
        home_alarm_system_cfg.port_leds_cfg.prt_type = svr_pkg::AP_NONE;
        home_alarm_system_cfg.port_leds_cfg.is_active = svr_pkg::SVR_ACTIVE;
        home_alarm_system_cfg.port_leds_cfg.spec_cfg = svr_pkg::NORMAL;
        home_alarm_system_cfg.port_leds_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        home_alarm_system_cfg.port_sg_data_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_sg_data  = svr_env#(8)::type_id::create("env_slave_svr_sg_data", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_sg_data*", "cfg", home_alarm_system_cfg.port_sg_data_cfg);
        home_alarm_system_cfg.port_sg_data_cfg.prt_type = svr_pkg::AP_NONE;
        home_alarm_system_cfg.port_sg_data_cfg.is_active = svr_pkg::SVR_ACTIVE;
        home_alarm_system_cfg.port_sg_data_cfg.spec_cfg = svr_pkg::NORMAL;
        home_alarm_system_cfg.port_sg_data_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        home_alarm_system_cfg.port_sg_enable_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_sg_enable  = svr_env#(4)::type_id::create("env_slave_svr_sg_enable", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_sg_enable*", "cfg", home_alarm_system_cfg.port_sg_enable_cfg);
        home_alarm_system_cfg.port_sg_enable_cfg.prt_type = svr_pkg::AP_NONE;
        home_alarm_system_cfg.port_sg_enable_cfg.is_active = svr_pkg::SVR_ACTIVE;
        home_alarm_system_cfg.port_sg_enable_cfg.spec_cfg = svr_pkg::NORMAL;
        home_alarm_system_cfg.port_sg_enable_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = home_alarm_system_reference_model::type_id::create("refm", this);


        uvm_config_db#(home_alarm_system_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = home_alarm_system_subsystem_monitor::type_id::create("subsys_mon", this);


        home_alarm_system_virtual_sqr = home_alarm_system_virtual_sequencer::type_id::create("home_alarm_system_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void home_alarm_system_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        home_alarm_system_virtual_sqr.svr_port_slide_switches_sqr = env_master_svr_slide_switches.m_agt.sqr;
        env_master_svr_slide_switches.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_slide_switches_imp);
 
        home_alarm_system_virtual_sqr.svr_port_leds_sqr = env_slave_svr_leds.s_agt.sqr;
        env_slave_svr_leds.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_leds_imp);
 
        home_alarm_system_virtual_sqr.svr_port_sg_data_sqr = env_slave_svr_sg_data.s_agt.sqr;
        env_slave_svr_sg_data.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_sg_data_imp);
 
        home_alarm_system_virtual_sqr.svr_port_sg_enable_sqr = env_slave_svr_sg_enable.s_agt.sqr;
        env_slave_svr_sg_enable.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_sg_enable_imp);
 
        refm.home_alarm_system_cfg = home_alarm_system_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task home_alarm_system_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "home_alarm_system_env is running", UVM_LOW)
    endtask


`endif
