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
import simple_calculator_subsystem_pkg::*;
`include "simple_calculator_subsys_test_sequence_lib.sv"
`include "simple_calculator_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_simple_calculator_top.AESL_clock), .reset(apatb_simple_calculator_top.AESL_reset) );
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(5)  svr_a_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign apatb_simple_calculator_top.a = svr_a_if.data[4:0];
    assign svr_a_if.ready = svr_a_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(5) )::set(null, "uvm_test_top.top_env.env_master_svr_a.*", "vif", svr_a_if);
    end


    svr_if #(5)  svr_b_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign apatb_simple_calculator_top.b = svr_b_if.data[4:0];
    assign svr_b_if.ready = svr_b_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(5) )::set(null, "uvm_test_top.top_env.env_master_svr_b.*", "vif", svr_b_if);
    end


    svr_if #(1)  svr_hex_dec_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign apatb_simple_calculator_top.hex_dec = svr_hex_dec_if.data[0:0];
    assign svr_hex_dec_if.ready = svr_hex_dec_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_hex_dec.*", "vif", svr_hex_dec_if);
    end


    svr_if #(4)  svr_code_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign apatb_simple_calculator_top.code = svr_code_if.data[3:0];
    assign svr_code_if.ready = svr_code_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(4) )::set(null, "uvm_test_top.top_env.env_master_svr_code.*", "vif", svr_code_if);
    end


    svr_if #(4)  svr_select_digit_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign apatb_simple_calculator_top.select_digit = svr_select_digit_if.data[3:0];
    assign svr_select_digit_if.ready = svr_select_digit_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(4) )::set(null, "uvm_test_top.top_env.env_master_svr_select_digit.*", "vif", svr_select_digit_if);
    end


    svr_if #(16)  svr_leds_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign svr_leds_if.data[15:0] = apatb_simple_calculator_top.leds;
    assign svr_leds_if.valid = misc_if.dut2tb_ap_done;
    assign svr_leds_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_slave_svr_leds.*", "vif", svr_leds_if);
    end


    svr_if #(8)  svr_segment_data_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign svr_segment_data_if.data[7:0] = apatb_simple_calculator_top.segment_data;
    assign svr_segment_data_if.valid = misc_if.dut2tb_ap_done;
    assign svr_segment_data_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(8) )::set(null, "uvm_test_top.top_env.env_slave_svr_segment_data.*", "vif", svr_segment_data_if);
    end


    svr_if #(4)  svr_segment_enable_if    (.clk  (apatb_simple_calculator_top.AESL_clock), .rst(apatb_simple_calculator_top.AESL_reset));
    assign svr_segment_enable_if.data[3:0] = apatb_simple_calculator_top.segment_enable;
    assign svr_segment_enable_if.valid = misc_if.dut2tb_ap_done;
    assign svr_segment_enable_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(4) )::set(null, "uvm_test_top.top_env.env_slave_svr_segment_enable.*", "vif", svr_segment_enable_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
