//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SIMPLE_CALCULATOR_SUBSYS_TEST_SEQUENCE_LIB__SV                                              
    `define SIMPLE_CALCULATOR_SUBSYS_TEST_SEQUENCE_LIB__SV                                          
                                                                                                    
    `define AUTOTB_TVIN_a_a  "../tv/cdatafile/c.simple_calculator.autotvin_a.dat" 
    `define AUTOTB_TVIN_b_b  "../tv/cdatafile/c.simple_calculator.autotvin_b.dat" 
    `define AUTOTB_TVIN_hex_dec_hex_dec  "../tv/cdatafile/c.simple_calculator.autotvin_hex_dec.dat" 
    `define AUTOTB_TVIN_code_code  "../tv/cdatafile/c.simple_calculator.autotvin_code.dat" 
    `define AUTOTB_TVIN_select_digit_select_digit  "../tv/cdatafile/c.simple_calculator.autotvin_select_digit.dat" 
                                                                                                    
    `include "uvm_macros.svh"                                                                     
                                                                                                    
    class simple_calculator_subsys_test_sequence_lib extends uvm_sequence;                                
                                                                                                    
        function new (string name = "simple_calculator_subsys_test_sequence_lib");                      
            super.new(name);                                                                        
            `uvm_info(this.get_full_name(), "new is called", UVM_LOW)                             
        endfunction                                                                                 
                                                                                                    
        `uvm_object_utils(simple_calculator_subsys_test_sequence_lib)                                     
        `uvm_declare_p_sequencer(simple_calculator_virtual_sequencer)                                     
                                                                                                    
        virtual task body();                                                                        
            uvm_phase starting_phase;                                                               
            virtual interface misc_interface misc_if;                                               
            simple_calculator_reference_model refm;                                                       
                                                                                                    
            string file_queue_a [$];                                                         
            integer bitwidth_queue_a [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(5) svr_port_a_seq;            
            svr_pkg::svr_random_sequence#(5) svr_port_random_port_a_seq;

            string file_queue_b [$];                                                         
            integer bitwidth_queue_b [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(5) svr_port_b_seq;            
            svr_pkg::svr_random_sequence#(5) svr_port_random_port_b_seq;

            string file_queue_hex_dec [$];                                                         
            integer bitwidth_queue_hex_dec [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(1) svr_port_hex_dec_seq;            
            svr_pkg::svr_random_sequence#(1) svr_port_random_port_hex_dec_seq;

            string file_queue_code [$];                                                         
            integer bitwidth_queue_code [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(4) svr_port_code_seq;            
            svr_pkg::svr_random_sequence#(4) svr_port_random_port_code_seq;

            string file_queue_select_digit [$];                                                         
            integer bitwidth_queue_select_digit [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(4) svr_port_select_digit_seq;            
            svr_pkg::svr_random_sequence#(4) svr_port_random_port_select_digit_seq;

            svr_pkg::svr_slave_sequence #(16) svr_port_leds_seq;            

            svr_pkg::svr_slave_sequence #(8) svr_port_segment_data_seq;            

            svr_pkg::svr_slave_sequence #(4) svr_port_segment_enable_seq;            


            if (!uvm_config_db#(simple_calculator_reference_model)::get(p_sequencer,"", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No reference model")
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_LOW)

            `uvm_info(this.get_full_name(), "body is called", UVM_LOW)
            starting_phase = this.get_starting_phase();
            if (starting_phase != null) begin
                `uvm_info(this.get_full_name(), "starting_phase not null", UVM_LOW)
                starting_phase.raise_objection(this);
            end
            else
                `uvm_info(this.get_full_name(), "starting_phase null" , UVM_LOW)

            misc_if = refm.misc_if;


            //phase_done.set_drain_time(this, 0ns);
            wait(refm.misc_if.reset === 0);
            ->refm.misc_if.initialed_evt;

            fork
                begin
                    fork
                        begin
                            string keystr_delay;
                            file_queue_a.push_back(`AUTOTB_TVIN_a_a);
                            bitwidth_queue_a.push_back(5);

                            `uvm_create_on(svr_port_a_seq, p_sequencer.svr_port_a_sqr);
                            svr_port_a_seq.misc_if = refm.misc_if;
                            svr_port_a_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_a_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_a_seq.finish   = refm.finish;
                            svr_port_a_seq.file_rd.config_file(file_queue_a, bitwidth_queue_a);
                            if( refm.simple_calculator_cfg.port_a_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_a_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_a_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_b.push_back(`AUTOTB_TVIN_b_b);
                            bitwidth_queue_b.push_back(5);

                            `uvm_create_on(svr_port_b_seq, p_sequencer.svr_port_b_sqr);
                            svr_port_b_seq.misc_if = refm.misc_if;
                            svr_port_b_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_b_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_b_seq.finish   = refm.finish;
                            svr_port_b_seq.file_rd.config_file(file_queue_b, bitwidth_queue_b);
                            if( refm.simple_calculator_cfg.port_b_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_b_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_b_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_hex_dec.push_back(`AUTOTB_TVIN_hex_dec_hex_dec);
                            bitwidth_queue_hex_dec.push_back(1);

                            `uvm_create_on(svr_port_hex_dec_seq, p_sequencer.svr_port_hex_dec_sqr);
                            svr_port_hex_dec_seq.misc_if = refm.misc_if;
                            svr_port_hex_dec_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_hex_dec_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_hex_dec_seq.finish   = refm.finish;
                            svr_port_hex_dec_seq.file_rd.config_file(file_queue_hex_dec, bitwidth_queue_hex_dec);
                            if( refm.simple_calculator_cfg.port_hex_dec_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_hex_dec_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_hex_dec_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_code.push_back(`AUTOTB_TVIN_code_code);
                            bitwidth_queue_code.push_back(4);

                            `uvm_create_on(svr_port_code_seq, p_sequencer.svr_port_code_sqr);
                            svr_port_code_seq.misc_if = refm.misc_if;
                            svr_port_code_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_code_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_code_seq.finish   = refm.finish;
                            svr_port_code_seq.file_rd.config_file(file_queue_code, bitwidth_queue_code);
                            if( refm.simple_calculator_cfg.port_code_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_code_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_code_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_select_digit.push_back(`AUTOTB_TVIN_select_digit_select_digit);
                            bitwidth_queue_select_digit.push_back(4);

                            `uvm_create_on(svr_port_select_digit_seq, p_sequencer.svr_port_select_digit_sqr);
                            svr_port_select_digit_seq.misc_if = refm.misc_if;
                            svr_port_select_digit_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_select_digit_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_select_digit_seq.finish   = refm.finish;
                            svr_port_select_digit_seq.file_rd.config_file(file_queue_select_digit, bitwidth_queue_select_digit);
                            if( refm.simple_calculator_cfg.port_select_digit_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_select_digit_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_select_digit_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_leds_seq, p_sequencer.svr_port_leds_sqr);
                            svr_port_leds_seq.misc_if = refm.misc_if;
                            svr_port_leds_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_leds_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_leds_seq.finish   = refm.finish;
                            svr_port_leds_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_leds_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_segment_data_seq, p_sequencer.svr_port_segment_data_sqr);
                            svr_port_segment_data_seq.misc_if = refm.misc_if;
                            svr_port_segment_data_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_segment_data_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_segment_data_seq.finish   = refm.finish;
                            svr_port_segment_data_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_segment_data_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_segment_enable_seq, p_sequencer.svr_port_segment_enable_sqr);
                            svr_port_segment_enable_seq.misc_if = refm.misc_if;
                            svr_port_segment_enable_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_segment_enable_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_segment_enable_seq.finish   = refm.finish;
                            svr_port_segment_enable_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_segment_enable_seq);     
                        end                                               
                        begin
                            wait(svr_port_a_seq&&svr_port_b_seq&&svr_port_hex_dec_seq&&svr_port_code_seq&&svr_port_select_digit_seq);
                            forever begin
                                wait(svr_port_a_seq.one_sect_read&&svr_port_b_seq.one_sect_read&&svr_port_hex_dec_seq.one_sect_read&&svr_port_code_seq.one_sect_read&&svr_port_select_digit_seq.one_sect_read);
                                svr_port_a_seq.one_sect_read = 0;
                                svr_port_b_seq.one_sect_read = 0;
                                svr_port_hex_dec_seq.one_sect_read = 0;
                                svr_port_code_seq.one_sect_read = 0;
                                svr_port_select_digit_seq.one_sect_read = 0;
                                -> refm.allsvr_input_done;
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<65536; j++) begin
                                #0; refm.misc_if.tb2dut_ap_start = 1;
                                fork
                                    begin
                                        @(refm.dut2tb_ap_done);
                                    end
                                    begin
                                        @(refm.dut2tb_ap_ready);
                                        #0; refm.misc_if.tb2dut_ap_start = 0;
                                    end
                                join
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<65536; j=j+refm.ap_done_cnt) begin
                                @refm.dut2tb_ap_done;
                                #0; refm.misc_if.tb2dut_ap_continue = 0;
                            end
                        end
                    join
                end

                begin
                    for(int j=0; j<65536; j=j+refm.ap_done_cnt) @refm.ap_done_for_nexttrans;
                    `uvm_info(this.get_full_name(), "autotb finished", UVM_LOW)
                    -> refm.finish;
                    refm.misc_if.finished = 1;
                    @(posedge refm.misc_if.clock);
                    refm.misc_if.finished = 0;
                    @(posedge refm.misc_if.clock);
                    -> refm.misc_if.finished_evt;
                end
            join_any
            repeat(5) @(posedge refm.misc_if.clock); //5 cycles delay for finish stuff. 5 is haphazard value

            p_sequencer.svr_port_a_sqr.stop_sequences();
            p_sequencer.svr_port_b_sqr.stop_sequences();
            p_sequencer.svr_port_hex_dec_sqr.stop_sequences();
            p_sequencer.svr_port_code_sqr.stop_sequences();
            p_sequencer.svr_port_select_digit_sqr.stop_sequences();
            p_sequencer.svr_port_leds_sqr.stop_sequences();
            p_sequencer.svr_port_segment_data_sqr.stop_sequences();
            p_sequencer.svr_port_segment_enable_sqr.stop_sequences();
            disable fork;
                                                                                                    
            starting_phase.drop_objection(this);                                                    
                                                                                                    
        endtask                                                                                     
    endclass                                                                                        
                                                                                                    
`endif                                                                                              
