//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SIMPLE_COMBINATIONAL_CIRCUIT_ENV__SV                                                                                   
    `define SIMPLE_COMBINATIONAL_CIRCUIT_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class simple_combinational_circuit_env extends uvm_env;                                                                          
                                                                                                                    
        simple_combinational_circuit_virtual_sequencer simple_combinational_circuit_virtual_sqr;                                                      
        simple_combinational_circuit_config simple_combinational_circuit_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(1) env_master_svr_a;
        svr_pkg::svr_env#(1) env_master_svr_b;
        svr_pkg::svr_env#(1) env_master_svr_c;
        svr_pkg::svr_env#(1) env_slave_svr_d;
                                                                                                                    
        simple_combinational_circuit_reference_model   refm;                                                                         
                                                                                                                    
        simple_combinational_circuit_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(simple_combinational_circuit_env)                                                                 
        `uvm_field_object (env_master_svr_a,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_b,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_c,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_d,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (simple_combinational_circuit_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (simple_combinational_circuit_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "simple_combinational_circuit_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void simple_combinational_circuit_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        simple_combinational_circuit_cfg = simple_combinational_circuit_config::type_id::create("simple_combinational_circuit_cfg", this);                           
                                                                                                                    
        simple_combinational_circuit_cfg.port_a_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_a  = svr_env#(1)::type_id::create("env_master_svr_a", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_a*", "cfg", simple_combinational_circuit_cfg.port_a_cfg);
        simple_combinational_circuit_cfg.port_a_cfg.prt_type = svr_pkg::AP_NONE;
        simple_combinational_circuit_cfg.port_a_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_combinational_circuit_cfg.port_a_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_combinational_circuit_cfg.port_a_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_combinational_circuit_cfg.port_b_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_b  = svr_env#(1)::type_id::create("env_master_svr_b", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_b*", "cfg", simple_combinational_circuit_cfg.port_b_cfg);
        simple_combinational_circuit_cfg.port_b_cfg.prt_type = svr_pkg::AP_NONE;
        simple_combinational_circuit_cfg.port_b_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_combinational_circuit_cfg.port_b_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_combinational_circuit_cfg.port_b_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_combinational_circuit_cfg.port_c_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_c  = svr_env#(1)::type_id::create("env_master_svr_c", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_c*", "cfg", simple_combinational_circuit_cfg.port_c_cfg);
        simple_combinational_circuit_cfg.port_c_cfg.prt_type = svr_pkg::AP_NONE;
        simple_combinational_circuit_cfg.port_c_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_combinational_circuit_cfg.port_c_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_combinational_circuit_cfg.port_c_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        simple_combinational_circuit_cfg.port_d_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_d  = svr_env#(1)::type_id::create("env_slave_svr_d", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_d*", "cfg", simple_combinational_circuit_cfg.port_d_cfg);
        simple_combinational_circuit_cfg.port_d_cfg.prt_type = svr_pkg::AP_NONE;
        simple_combinational_circuit_cfg.port_d_cfg.is_active = svr_pkg::SVR_ACTIVE;
        simple_combinational_circuit_cfg.port_d_cfg.spec_cfg = svr_pkg::NORMAL;
        simple_combinational_circuit_cfg.port_d_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = simple_combinational_circuit_reference_model::type_id::create("refm", this);


        uvm_config_db#(simple_combinational_circuit_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = simple_combinational_circuit_subsystem_monitor::type_id::create("subsys_mon", this);


        simple_combinational_circuit_virtual_sqr = simple_combinational_circuit_virtual_sequencer::type_id::create("simple_combinational_circuit_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void simple_combinational_circuit_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        simple_combinational_circuit_virtual_sqr.svr_port_a_sqr = env_master_svr_a.m_agt.sqr;
        env_master_svr_a.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_a_imp);
 
        simple_combinational_circuit_virtual_sqr.svr_port_b_sqr = env_master_svr_b.m_agt.sqr;
        env_master_svr_b.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_b_imp);
 
        simple_combinational_circuit_virtual_sqr.svr_port_c_sqr = env_master_svr_c.m_agt.sqr;
        env_master_svr_c.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_c_imp);
 
        simple_combinational_circuit_virtual_sqr.svr_port_d_sqr = env_slave_svr_d.s_agt.sqr;
        env_slave_svr_d.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_d_imp);
 
        refm.simple_combinational_circuit_cfg = simple_combinational_circuit_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task simple_combinational_circuit_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "simple_combinational_circuit_env is running", UVM_LOW)
    endtask


`endif
