//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef TRAFFIC_LIGHT_SUBSYSTEM_MONITOR_SV
`define TRAFFIC_LIGHT_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_r)
`uvm_analysis_imp_decl(_svr_master_l)
`uvm_analysis_imp_decl(_svr_master_u)
`uvm_analysis_imp_decl(_svr_master_d)
`uvm_analysis_imp_decl(_svr_slave_ew)
`uvm_analysis_imp_decl(_svr_slave_ns)

class traffic_light_subsystem_monitor extends uvm_component;

    traffic_light_reference_model refm;
    traffic_light_scoreboard scbd;

    `uvm_component_utils_begin(traffic_light_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_r#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_master_r_imp;
    uvm_analysis_imp_svr_master_l#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_master_l_imp;
    uvm_analysis_imp_svr_master_u#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_master_u_imp;
    uvm_analysis_imp_svr_master_d#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_master_d_imp;
    uvm_analysis_imp_svr_slave_ew#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_slave_ew_imp;
    uvm_analysis_imp_svr_slave_ns#(svr_pkg::svr_transfer#(1), traffic_light_subsystem_monitor) svr_slave_ns_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(traffic_light_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = traffic_light_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_r_imp = new("svr_master_r_imp", this);
        svr_master_l_imp = new("svr_master_l_imp", this);
        svr_master_u_imp = new("svr_master_u_imp", this);
        svr_master_d_imp = new("svr_master_d_imp", this);
        svr_slave_ew_imp = new("svr_slave_ew_imp", this);
        svr_slave_ns_imp = new("svr_slave_ns_imp", this);
    endfunction

    virtual function void write_svr_master_r(svr_transfer#(1) tr);
        refm.write_svr_master_r(tr);
        scbd.write_svr_master_r(tr);
    endfunction

    virtual function void write_svr_master_l(svr_transfer#(1) tr);
        refm.write_svr_master_l(tr);
        scbd.write_svr_master_l(tr);
    endfunction

    virtual function void write_svr_master_u(svr_transfer#(1) tr);
        refm.write_svr_master_u(tr);
        scbd.write_svr_master_u(tr);
    endfunction

    virtual function void write_svr_master_d(svr_transfer#(1) tr);
        refm.write_svr_master_d(tr);
        scbd.write_svr_master_d(tr);
    endfunction

    virtual function void write_svr_slave_ew(svr_transfer#(1) tr);
        refm.write_svr_slave_ew(tr);
        scbd.write_svr_slave_ew(tr);
    endfunction

    virtual function void write_svr_slave_ns(svr_transfer#(1) tr);
        refm.write_svr_slave_ns(tr);
        scbd.write_svr_slave_ns(tr);
    endfunction
endclass
`endif
