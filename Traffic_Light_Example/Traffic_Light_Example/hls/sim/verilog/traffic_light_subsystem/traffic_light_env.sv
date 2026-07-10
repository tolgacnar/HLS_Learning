//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TRAFFIC_LIGHT_ENV__SV                                                                                   
    `define TRAFFIC_LIGHT_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class traffic_light_env extends uvm_env;                                                                          
                                                                                                                    
        traffic_light_virtual_sequencer traffic_light_virtual_sqr;                                                      
        traffic_light_config traffic_light_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(1) env_master_svr_r;
        svr_pkg::svr_env#(1) env_master_svr_l;
        svr_pkg::svr_env#(1) env_master_svr_u;
        svr_pkg::svr_env#(1) env_master_svr_d;
        svr_pkg::svr_env#(1) env_slave_svr_ew;
        svr_pkg::svr_env#(1) env_slave_svr_ns;
                                                                                                                    
        traffic_light_reference_model   refm;                                                                         
                                                                                                                    
        traffic_light_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(traffic_light_env)                                                                 
        `uvm_field_object (env_master_svr_r,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_l,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_u,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_d,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_ew,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_ns,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (traffic_light_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (traffic_light_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "traffic_light_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void traffic_light_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        traffic_light_cfg = traffic_light_config::type_id::create("traffic_light_cfg", this);                           
                                                                                                                    
        traffic_light_cfg.port_r_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_r  = svr_env#(1)::type_id::create("env_master_svr_r", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_r*", "cfg", traffic_light_cfg.port_r_cfg);
        traffic_light_cfg.port_r_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_r_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_r_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_r_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        traffic_light_cfg.port_l_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_l  = svr_env#(1)::type_id::create("env_master_svr_l", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_l*", "cfg", traffic_light_cfg.port_l_cfg);
        traffic_light_cfg.port_l_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_l_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_l_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_l_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        traffic_light_cfg.port_u_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_u  = svr_env#(1)::type_id::create("env_master_svr_u", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_u*", "cfg", traffic_light_cfg.port_u_cfg);
        traffic_light_cfg.port_u_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_u_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_u_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_u_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        traffic_light_cfg.port_d_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_d  = svr_env#(1)::type_id::create("env_master_svr_d", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_d*", "cfg", traffic_light_cfg.port_d_cfg);
        traffic_light_cfg.port_d_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_d_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_d_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_d_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        traffic_light_cfg.port_ew_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_ew  = svr_env#(1)::type_id::create("env_slave_svr_ew", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_ew*", "cfg", traffic_light_cfg.port_ew_cfg);
        traffic_light_cfg.port_ew_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_ew_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_ew_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_ew_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        traffic_light_cfg.port_ns_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_ns  = svr_env#(1)::type_id::create("env_slave_svr_ns", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_ns*", "cfg", traffic_light_cfg.port_ns_cfg);
        traffic_light_cfg.port_ns_cfg.prt_type = svr_pkg::AP_NONE;
        traffic_light_cfg.port_ns_cfg.is_active = svr_pkg::SVR_ACTIVE;
        traffic_light_cfg.port_ns_cfg.spec_cfg = svr_pkg::NORMAL;
        traffic_light_cfg.port_ns_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = traffic_light_reference_model::type_id::create("refm", this);


        uvm_config_db#(traffic_light_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = traffic_light_subsystem_monitor::type_id::create("subsys_mon", this);


        traffic_light_virtual_sqr = traffic_light_virtual_sequencer::type_id::create("traffic_light_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void traffic_light_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        traffic_light_virtual_sqr.svr_port_r_sqr = env_master_svr_r.m_agt.sqr;
        env_master_svr_r.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_r_imp);
 
        traffic_light_virtual_sqr.svr_port_l_sqr = env_master_svr_l.m_agt.sqr;
        env_master_svr_l.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_l_imp);
 
        traffic_light_virtual_sqr.svr_port_u_sqr = env_master_svr_u.m_agt.sqr;
        env_master_svr_u.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_u_imp);
 
        traffic_light_virtual_sqr.svr_port_d_sqr = env_master_svr_d.m_agt.sqr;
        env_master_svr_d.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_d_imp);
 
        traffic_light_virtual_sqr.svr_port_ew_sqr = env_slave_svr_ew.s_agt.sqr;
        env_slave_svr_ew.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_ew_imp);
 
        traffic_light_virtual_sqr.svr_port_ns_sqr = env_slave_svr_ns.s_agt.sqr;
        env_slave_svr_ns.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_ns_imp);
 
        refm.traffic_light_cfg = traffic_light_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task traffic_light_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "traffic_light_env is running", UVM_LOW)
    endtask


`endif
