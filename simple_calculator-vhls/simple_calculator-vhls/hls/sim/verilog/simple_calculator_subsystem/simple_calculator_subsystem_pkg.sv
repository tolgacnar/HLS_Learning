//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`timescale 1ns/1ps 

`ifndef SIMPLE_CALCULATOR_SUBSYSTEM_PKG__SV          
    `define SIMPLE_CALCULATOR_SUBSYSTEM_PKG__SV      
                                                     
    package simple_calculator_subsystem_pkg;               
                                                     
        import uvm_pkg::*;                           
        import file_agent_pkg::*;                    
        import svr_pkg::*;
                                                     
        `include "uvm_macros.svh"                  
                                                     
        `include "simple_calculator_config.sv"           
        `include "simple_calculator_reference_model.sv"  
        `include "simple_calculator_scoreboard.sv"       
        `include "simple_calculator_subsystem_monitor.sv"
        `include "simple_calculator_virtual_sequencer.sv"
        `include "simple_calculator_pkg_sequence_lib.sv" 
        `include "simple_calculator_env.sv"              
                                                     
    endpackage                                       
                                                     
`endif                                               
