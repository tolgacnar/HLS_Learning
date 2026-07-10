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
import home_alarm_system_subsystem_pkg::*;
`include "home_alarm_system_subsys_test_sequence_lib.sv"
`include "home_alarm_system_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_home_alarm_system_top.AESL_clock), .reset(apatb_home_alarm_system_top.AESL_reset) );
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(16)  svr_slide_switches_if    (.clk  (apatb_home_alarm_system_top.AESL_clock), .rst(apatb_home_alarm_system_top.AESL_reset));
    assign apatb_home_alarm_system_top.slide_switches = svr_slide_switches_if.data[15:0];
    assign svr_slide_switches_if.ready = svr_slide_switches_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_slide_switches.*", "vif", svr_slide_switches_if);
    end


    svr_if #(16)  svr_leds_if    (.clk  (apatb_home_alarm_system_top.AESL_clock), .rst(apatb_home_alarm_system_top.AESL_reset));
    assign svr_leds_if.data[15:0] = apatb_home_alarm_system_top.leds;
    assign svr_leds_if.valid = misc_if.dut2tb_ap_done;
    assign svr_leds_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_slave_svr_leds.*", "vif", svr_leds_if);
    end


    svr_if #(8)  svr_sg_data_if    (.clk  (apatb_home_alarm_system_top.AESL_clock), .rst(apatb_home_alarm_system_top.AESL_reset));
    assign svr_sg_data_if.data[7:0] = apatb_home_alarm_system_top.sg_data;
    assign svr_sg_data_if.valid = misc_if.dut2tb_ap_done;
    assign svr_sg_data_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(8) )::set(null, "uvm_test_top.top_env.env_slave_svr_sg_data.*", "vif", svr_sg_data_if);
    end


    svr_if #(4)  svr_sg_enable_if    (.clk  (apatb_home_alarm_system_top.AESL_clock), .rst(apatb_home_alarm_system_top.AESL_reset));
    assign svr_sg_enable_if.data[3:0] = apatb_home_alarm_system_top.sg_enable;
    assign svr_sg_enable_if.valid = misc_if.dut2tb_ap_done;
    assign svr_sg_enable_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(4) )::set(null, "uvm_test_top.top_env.env_slave_svr_sg_enable.*", "vif", svr_sg_enable_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
