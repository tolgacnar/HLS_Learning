//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`timescale 1ns/1ps 

`ifndef HOME_ALARM_SYSTEM_SUBSYSTEM_PKG__SV          
    `define HOME_ALARM_SYSTEM_SUBSYSTEM_PKG__SV      
                                                     
    package home_alarm_system_subsystem_pkg;               
                                                     
        import uvm_pkg::*;                           
        import file_agent_pkg::*;                    
        import svr_pkg::*;
                                                     
        `include "uvm_macros.svh"                  
                                                     
        `include "home_alarm_system_config.sv"           
        `include "home_alarm_system_reference_model.sv"  
        `include "home_alarm_system_scoreboard.sv"       
        `include "home_alarm_system_subsystem_monitor.sv"
        `include "home_alarm_system_virtual_sequencer.sv"
        `include "home_alarm_system_pkg_sequence_lib.sv" 
        `include "home_alarm_system_env.sv"              
                                                     
    endpackage                                       
                                                     
`endif                                               
