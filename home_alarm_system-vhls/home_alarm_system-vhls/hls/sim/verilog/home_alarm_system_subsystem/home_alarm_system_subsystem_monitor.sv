//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef HOME_ALARM_SYSTEM_SUBSYSTEM_MONITOR_SV
`define HOME_ALARM_SYSTEM_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_slide_switches)
`uvm_analysis_imp_decl(_svr_slave_leds)
`uvm_analysis_imp_decl(_svr_slave_sg_data)
`uvm_analysis_imp_decl(_svr_slave_sg_enable)

class home_alarm_system_subsystem_monitor extends uvm_component;

    home_alarm_system_reference_model refm;
    home_alarm_system_scoreboard scbd;

    `uvm_component_utils_begin(home_alarm_system_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_slide_switches#(svr_pkg::svr_transfer#(16), home_alarm_system_subsystem_monitor) svr_master_slide_switches_imp;
    uvm_analysis_imp_svr_slave_leds#(svr_pkg::svr_transfer#(16), home_alarm_system_subsystem_monitor) svr_slave_leds_imp;
    uvm_analysis_imp_svr_slave_sg_data#(svr_pkg::svr_transfer#(8), home_alarm_system_subsystem_monitor) svr_slave_sg_data_imp;
    uvm_analysis_imp_svr_slave_sg_enable#(svr_pkg::svr_transfer#(4), home_alarm_system_subsystem_monitor) svr_slave_sg_enable_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(home_alarm_system_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = home_alarm_system_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_slide_switches_imp = new("svr_master_slide_switches_imp", this);
        svr_slave_leds_imp = new("svr_slave_leds_imp", this);
        svr_slave_sg_data_imp = new("svr_slave_sg_data_imp", this);
        svr_slave_sg_enable_imp = new("svr_slave_sg_enable_imp", this);
    endfunction

    virtual function void write_svr_master_slide_switches(svr_transfer#(16) tr);
        refm.write_svr_master_slide_switches(tr);
        scbd.write_svr_master_slide_switches(tr);
    endfunction

    virtual function void write_svr_slave_leds(svr_transfer#(16) tr);
        refm.write_svr_slave_leds(tr);
        scbd.write_svr_slave_leds(tr);
    endfunction

    virtual function void write_svr_slave_sg_data(svr_transfer#(8) tr);
        refm.write_svr_slave_sg_data(tr);
        scbd.write_svr_slave_sg_data(tr);
    endfunction

    virtual function void write_svr_slave_sg_enable(svr_transfer#(4) tr);
        refm.write_svr_slave_sg_enable(tr);
        scbd.write_svr_slave_sg_enable(tr);
    endfunction
endclass
`endif
