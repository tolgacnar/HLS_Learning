//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`timescale 1ns/1ps 

`ifndef TRAFFIC_LIGHT_SUBSYSTEM_PKG__SV          
    `define TRAFFIC_LIGHT_SUBSYSTEM_PKG__SV      
                                                     
    package traffic_light_subsystem_pkg;               
                                                     
        import uvm_pkg::*;                           
        import file_agent_pkg::*;                    
        import svr_pkg::*;
                                                     
        `include "uvm_macros.svh"                  
                                                     
        `include "traffic_light_config.sv"           
        `include "traffic_light_reference_model.sv"  
        `include "traffic_light_scoreboard.sv"       
        `include "traffic_light_subsystem_monitor.sv"
        `include "traffic_light_virtual_sequencer.sv"
        `include "traffic_light_pkg_sequence_lib.sv" 
        `include "traffic_light_env.sv"              
                                                     
    endpackage                                       
                                                     
`endif                                               
