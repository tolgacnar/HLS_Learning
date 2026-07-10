//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_SUBSYSTEM_MONITOR_SV
`define SINGLE_DIGIT_SEVEN_SEGMENT_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_digit)
`uvm_analysis_imp_decl(_svr_slave_code7segment)
`uvm_analysis_imp_decl(_svr_slave_anods)

class single_digit_seven_segment_subsystem_monitor extends uvm_component;

    single_digit_seven_segment_reference_model refm;
    single_digit_seven_segment_scoreboard scbd;

    `uvm_component_utils_begin(single_digit_seven_segment_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_digit#(svr_pkg::svr_transfer#(8), single_digit_seven_segment_subsystem_monitor) svr_master_digit_imp;
    uvm_analysis_imp_svr_slave_code7segment#(svr_pkg::svr_transfer#(8), single_digit_seven_segment_subsystem_monitor) svr_slave_code7segment_imp;
    uvm_analysis_imp_svr_slave_anods#(svr_pkg::svr_transfer#(4), single_digit_seven_segment_subsystem_monitor) svr_slave_anods_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(single_digit_seven_segment_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = single_digit_seven_segment_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_digit_imp = new("svr_master_digit_imp", this);
        svr_slave_code7segment_imp = new("svr_slave_code7segment_imp", this);
        svr_slave_anods_imp = new("svr_slave_anods_imp", this);
    endfunction

    virtual function void write_svr_master_digit(svr_transfer#(8) tr);
        refm.write_svr_master_digit(tr);
        scbd.write_svr_master_digit(tr);
    endfunction

    virtual function void write_svr_slave_code7segment(svr_transfer#(8) tr);
        refm.write_svr_slave_code7segment(tr);
        scbd.write_svr_slave_code7segment(tr);
    endfunction

    virtual function void write_svr_slave_anods(svr_transfer#(4) tr);
        refm.write_svr_slave_anods(tr);
        scbd.write_svr_slave_anods(tr);
    endfunction
endclass
`endif
