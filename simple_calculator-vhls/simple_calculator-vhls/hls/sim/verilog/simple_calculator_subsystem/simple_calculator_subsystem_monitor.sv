//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SIMPLE_CALCULATOR_SUBSYSTEM_MONITOR_SV
`define SIMPLE_CALCULATOR_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_a)
`uvm_analysis_imp_decl(_svr_master_b)
`uvm_analysis_imp_decl(_svr_master_hex_dec)
`uvm_analysis_imp_decl(_svr_master_code)
`uvm_analysis_imp_decl(_svr_master_select_digit)
`uvm_analysis_imp_decl(_svr_slave_leds)
`uvm_analysis_imp_decl(_svr_slave_segment_data)
`uvm_analysis_imp_decl(_svr_slave_segment_enable)

class simple_calculator_subsystem_monitor extends uvm_component;

    simple_calculator_reference_model refm;
    simple_calculator_scoreboard scbd;

    `uvm_component_utils_begin(simple_calculator_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_a#(svr_pkg::svr_transfer#(5), simple_calculator_subsystem_monitor) svr_master_a_imp;
    uvm_analysis_imp_svr_master_b#(svr_pkg::svr_transfer#(5), simple_calculator_subsystem_monitor) svr_master_b_imp;
    uvm_analysis_imp_svr_master_hex_dec#(svr_pkg::svr_transfer#(1), simple_calculator_subsystem_monitor) svr_master_hex_dec_imp;
    uvm_analysis_imp_svr_master_code#(svr_pkg::svr_transfer#(4), simple_calculator_subsystem_monitor) svr_master_code_imp;
    uvm_analysis_imp_svr_master_select_digit#(svr_pkg::svr_transfer#(4), simple_calculator_subsystem_monitor) svr_master_select_digit_imp;
    uvm_analysis_imp_svr_slave_leds#(svr_pkg::svr_transfer#(16), simple_calculator_subsystem_monitor) svr_slave_leds_imp;
    uvm_analysis_imp_svr_slave_segment_data#(svr_pkg::svr_transfer#(8), simple_calculator_subsystem_monitor) svr_slave_segment_data_imp;
    uvm_analysis_imp_svr_slave_segment_enable#(svr_pkg::svr_transfer#(4), simple_calculator_subsystem_monitor) svr_slave_segment_enable_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(simple_calculator_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = simple_calculator_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_a_imp = new("svr_master_a_imp", this);
        svr_master_b_imp = new("svr_master_b_imp", this);
        svr_master_hex_dec_imp = new("svr_master_hex_dec_imp", this);
        svr_master_code_imp = new("svr_master_code_imp", this);
        svr_master_select_digit_imp = new("svr_master_select_digit_imp", this);
        svr_slave_leds_imp = new("svr_slave_leds_imp", this);
        svr_slave_segment_data_imp = new("svr_slave_segment_data_imp", this);
        svr_slave_segment_enable_imp = new("svr_slave_segment_enable_imp", this);
    endfunction

    virtual function void write_svr_master_a(svr_transfer#(5) tr);
        refm.write_svr_master_a(tr);
        scbd.write_svr_master_a(tr);
    endfunction

    virtual function void write_svr_master_b(svr_transfer#(5) tr);
        refm.write_svr_master_b(tr);
        scbd.write_svr_master_b(tr);
    endfunction

    virtual function void write_svr_master_hex_dec(svr_transfer#(1) tr);
        refm.write_svr_master_hex_dec(tr);
        scbd.write_svr_master_hex_dec(tr);
    endfunction

    virtual function void write_svr_master_code(svr_transfer#(4) tr);
        refm.write_svr_master_code(tr);
        scbd.write_svr_master_code(tr);
    endfunction

    virtual function void write_svr_master_select_digit(svr_transfer#(4) tr);
        refm.write_svr_master_select_digit(tr);
        scbd.write_svr_master_select_digit(tr);
    endfunction

    virtual function void write_svr_slave_leds(svr_transfer#(16) tr);
        refm.write_svr_slave_leds(tr);
        scbd.write_svr_slave_leds(tr);
    endfunction

    virtual function void write_svr_slave_segment_data(svr_transfer#(8) tr);
        refm.write_svr_slave_segment_data(tr);
        scbd.write_svr_slave_segment_data(tr);
    endfunction

    virtual function void write_svr_slave_segment_enable(svr_transfer#(4) tr);
        refm.write_svr_slave_segment_enable(tr);
        scbd.write_svr_slave_segment_enable(tr);
    endfunction
endclass
`endif
