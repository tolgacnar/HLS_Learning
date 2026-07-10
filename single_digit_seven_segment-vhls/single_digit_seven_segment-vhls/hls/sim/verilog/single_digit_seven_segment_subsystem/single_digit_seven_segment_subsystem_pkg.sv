//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`timescale 1ns/1ps 

`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_SUBSYSTEM_PKG__SV          
    `define SINGLE_DIGIT_SEVEN_SEGMENT_SUBSYSTEM_PKG__SV      
                                                     
    package single_digit_seven_segment_subsystem_pkg;               
                                                     
        import uvm_pkg::*;                           
        import file_agent_pkg::*;                    
        import svr_pkg::*;
                                                     
        `include "uvm_macros.svh"                  
                                                     
        `include "single_digit_seven_segment_config.sv"           
        `include "single_digit_seven_segment_reference_model.sv"  
        `include "single_digit_seven_segment_scoreboard.sv"       
        `include "single_digit_seven_segment_subsystem_monitor.sv"
        `include "single_digit_seven_segment_virtual_sequencer.sv"
        `include "single_digit_seven_segment_pkg_sequence_lib.sv" 
        `include "single_digit_seven_segment_env.sv"              
                                                     
    endpackage                                       
                                                     
`endif                                               
