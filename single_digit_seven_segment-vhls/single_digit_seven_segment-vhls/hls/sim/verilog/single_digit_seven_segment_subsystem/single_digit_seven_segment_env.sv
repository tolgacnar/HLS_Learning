//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_ENV__SV                                                                                   
    `define SINGLE_DIGIT_SEVEN_SEGMENT_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class single_digit_seven_segment_env extends uvm_env;                                                                          
                                                                                                                    
        single_digit_seven_segment_virtual_sequencer single_digit_seven_segment_virtual_sqr;                                                      
        single_digit_seven_segment_config single_digit_seven_segment_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(8) env_master_svr_digit;
        svr_pkg::svr_env#(8) env_slave_svr_code7segment;
        svr_pkg::svr_env#(4) env_slave_svr_anods;
                                                                                                                    
        single_digit_seven_segment_reference_model   refm;                                                                         
                                                                                                                    
        single_digit_seven_segment_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(single_digit_seven_segment_env)                                                                 
        `uvm_field_object (env_master_svr_digit,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_code7segment,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_anods,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (single_digit_seven_segment_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (single_digit_seven_segment_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "single_digit_seven_segment_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void single_digit_seven_segment_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        single_digit_seven_segment_cfg = single_digit_seven_segment_config::type_id::create("single_digit_seven_segment_cfg", this);                           
                                                                                                                    
        single_digit_seven_segment_cfg.port_digit_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_digit  = svr_env#(8)::type_id::create("env_master_svr_digit", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_digit*", "cfg", single_digit_seven_segment_cfg.port_digit_cfg);
        single_digit_seven_segment_cfg.port_digit_cfg.prt_type = svr_pkg::AP_NONE;
        single_digit_seven_segment_cfg.port_digit_cfg.is_active = svr_pkg::SVR_ACTIVE;
        single_digit_seven_segment_cfg.port_digit_cfg.spec_cfg = svr_pkg::NORMAL;
        single_digit_seven_segment_cfg.port_digit_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        single_digit_seven_segment_cfg.port_code7segment_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_code7segment  = svr_env#(8)::type_id::create("env_slave_svr_code7segment", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_code7segment*", "cfg", single_digit_seven_segment_cfg.port_code7segment_cfg);
        single_digit_seven_segment_cfg.port_code7segment_cfg.prt_type = svr_pkg::AP_NONE;
        single_digit_seven_segment_cfg.port_code7segment_cfg.is_active = svr_pkg::SVR_ACTIVE;
        single_digit_seven_segment_cfg.port_code7segment_cfg.spec_cfg = svr_pkg::NORMAL;
        single_digit_seven_segment_cfg.port_code7segment_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        single_digit_seven_segment_cfg.port_anods_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_anods  = svr_env#(4)::type_id::create("env_slave_svr_anods", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_anods*", "cfg", single_digit_seven_segment_cfg.port_anods_cfg);
        single_digit_seven_segment_cfg.port_anods_cfg.prt_type = svr_pkg::AP_NONE;
        single_digit_seven_segment_cfg.port_anods_cfg.is_active = svr_pkg::SVR_ACTIVE;
        single_digit_seven_segment_cfg.port_anods_cfg.spec_cfg = svr_pkg::NORMAL;
        single_digit_seven_segment_cfg.port_anods_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = single_digit_seven_segment_reference_model::type_id::create("refm", this);


        uvm_config_db#(single_digit_seven_segment_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = single_digit_seven_segment_subsystem_monitor::type_id::create("subsys_mon", this);


        single_digit_seven_segment_virtual_sqr = single_digit_seven_segment_virtual_sequencer::type_id::create("single_digit_seven_segment_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void single_digit_seven_segment_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        single_digit_seven_segment_virtual_sqr.svr_port_digit_sqr = env_master_svr_digit.m_agt.sqr;
        env_master_svr_digit.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_digit_imp);
 
        single_digit_seven_segment_virtual_sqr.svr_port_code7segment_sqr = env_slave_svr_code7segment.s_agt.sqr;
        env_slave_svr_code7segment.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_code7segment_imp);
 
        single_digit_seven_segment_virtual_sqr.svr_port_anods_sqr = env_slave_svr_anods.s_agt.sqr;
        env_slave_svr_anods.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_anods_imp);
 
        refm.single_digit_seven_segment_cfg = single_digit_seven_segment_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task single_digit_seven_segment_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "single_digit_seven_segment_env is running", UVM_LOW)
    endtask


`endif
