//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SV_MODULE_TOP_SV
`define SV_MODULE_TOP_SV


`timescale 1ns/1ps


`include "uvm_macros.svh"
import uvm_pkg::*;
import file_agent_pkg::*;
import svr_pkg::*;
import single_digit_seven_segment_subsystem_pkg::*;
`include "single_digit_seven_segment_subsys_test_sequence_lib.sv"
`include "single_digit_seven_segment_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_single_digit_seven_segment_top.AESL_clock), .reset(apatb_single_digit_seven_segment_top.AESL_reset) );
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(8)  svr_digit_if    (.clk  (apatb_single_digit_seven_segment_top.AESL_clock), .rst(apatb_single_digit_seven_segment_top.AESL_reset));
    assign apatb_single_digit_seven_segment_top.digit = svr_digit_if.data[7:0];
    assign svr_digit_if.ready = svr_digit_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(8) )::set(null, "uvm_test_top.top_env.env_master_svr_digit.*", "vif", svr_digit_if);
    end


    svr_if #(8)  svr_code7segment_if    (.clk  (apatb_single_digit_seven_segment_top.AESL_clock), .rst(apatb_single_digit_seven_segment_top.AESL_reset));
    assign svr_code7segment_if.data[7:0] = apatb_single_digit_seven_segment_top.code7segment;
    assign svr_code7segment_if.valid = misc_if.dut2tb_ap_done;
    assign svr_code7segment_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(8) )::set(null, "uvm_test_top.top_env.env_slave_svr_code7segment.*", "vif", svr_code7segment_if);
    end


    svr_if #(4)  svr_anods_if    (.clk  (apatb_single_digit_seven_segment_top.AESL_clock), .rst(apatb_single_digit_seven_segment_top.AESL_reset));
    assign svr_anods_if.data[3:0] = apatb_single_digit_seven_segment_top.anods;
    assign svr_anods_if.valid = misc_if.dut2tb_ap_done;
    assign svr_anods_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(4) )::set(null, "uvm_test_top.top_env.env_slave_svr_anods.*", "vif", svr_anods_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
