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
import traffic_light_subsystem_pkg::*;
`include "traffic_light_subsys_test_sequence_lib.sv"
`include "traffic_light_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_traffic_light_top.AESL_clock), .reset(apatb_traffic_light_top.AESL_reset) );
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(1)  svr_r_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign apatb_traffic_light_top.r = svr_r_if.data[0:0];
    assign svr_r_if.ready = svr_r_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_r.*", "vif", svr_r_if);
    end


    svr_if #(1)  svr_l_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign apatb_traffic_light_top.l = svr_l_if.data[0:0];
    assign svr_l_if.ready = svr_l_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_l.*", "vif", svr_l_if);
    end


    svr_if #(1)  svr_u_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign apatb_traffic_light_top.u = svr_u_if.data[0:0];
    assign svr_u_if.ready = svr_u_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_u.*", "vif", svr_u_if);
    end


    svr_if #(1)  svr_d_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign apatb_traffic_light_top.d = svr_d_if.data[0:0];
    assign svr_d_if.ready = svr_d_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_d.*", "vif", svr_d_if);
    end


    svr_if #(1)  svr_ew_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign svr_ew_if.data[0:0] = apatb_traffic_light_top.ew;
    assign svr_ew_if.valid = misc_if.dut2tb_ap_done;
    assign svr_ew_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_slave_svr_ew.*", "vif", svr_ew_if);
    end


    svr_if #(1)  svr_ns_if    (.clk  (apatb_traffic_light_top.AESL_clock), .rst(apatb_traffic_light_top.AESL_reset));
    assign svr_ns_if.data[0:0] = apatb_traffic_light_top.ns;
    assign svr_ns_if.valid = misc_if.dut2tb_ap_done;
    assign svr_ns_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_slave_svr_ns.*", "vif", svr_ns_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
