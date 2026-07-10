//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HOME_ALARM_SYSTEM_SUBSYS_TEST_SEQUENCE_LIB__SV                                              
    `define HOME_ALARM_SYSTEM_SUBSYS_TEST_SEQUENCE_LIB__SV                                          
                                                                                                    
    `define AUTOTB_TVIN_slide_switches_slide_switches  "../tv/cdatafile/c.home_alarm_system.autotvin_slide_switches.dat" 
                                                                                                    
    `include "uvm_macros.svh"                                                                     
                                                                                                    
    class home_alarm_system_subsys_test_sequence_lib extends uvm_sequence;                                
                                                                                                    
        function new (string name = "home_alarm_system_subsys_test_sequence_lib");                      
            super.new(name);                                                                        
            `uvm_info(this.get_full_name(), "new is called", UVM_LOW)                             
        endfunction                                                                                 
                                                                                                    
        `uvm_object_utils(home_alarm_system_subsys_test_sequence_lib)                                     
        `uvm_declare_p_sequencer(home_alarm_system_virtual_sequencer)                                     
                                                                                                    
        virtual task body();                                                                        
            uvm_phase starting_phase;                                                               
            virtual interface misc_interface misc_if;                                               
            home_alarm_system_reference_model refm;                                                       
                                                                                                    
            string file_queue_slide_switches [$];                                                         
            integer bitwidth_queue_slide_switches [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_slide_switches_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_slide_switches_seq;

            svr_pkg::svr_slave_sequence #(16) svr_port_leds_seq;            

            svr_pkg::svr_slave_sequence #(8) svr_port_sg_data_seq;            

            svr_pkg::svr_slave_sequence #(4) svr_port_sg_enable_seq;            


            if (!uvm_config_db#(home_alarm_system_reference_model)::get(p_sequencer,"", "refm", refm))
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
                            file_queue_slide_switches.push_back(`AUTOTB_TVIN_slide_switches_slide_switches);
                            bitwidth_queue_slide_switches.push_back(16);

                            `uvm_create_on(svr_port_slide_switches_seq, p_sequencer.svr_port_slide_switches_sqr);
                            svr_port_slide_switches_seq.misc_if = refm.misc_if;
                            svr_port_slide_switches_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_slide_switches_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_slide_switches_seq.finish   = refm.finish;
                            svr_port_slide_switches_seq.file_rd.config_file(file_queue_slide_switches, bitwidth_queue_slide_switches);
                            if( refm.home_alarm_system_cfg.port_slide_switches_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_slide_switches_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_slide_switches_seq);     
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
                            `uvm_create_on(svr_port_sg_data_seq, p_sequencer.svr_port_sg_data_sqr);
                            svr_port_sg_data_seq.misc_if = refm.misc_if;
                            svr_port_sg_data_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_sg_data_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_sg_data_seq.finish   = refm.finish;
                            svr_port_sg_data_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_sg_data_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_sg_enable_seq, p_sequencer.svr_port_sg_enable_sqr);
                            svr_port_sg_enable_seq.misc_if = refm.misc_if;
                            svr_port_sg_enable_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_sg_enable_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_sg_enable_seq.finish   = refm.finish;
                            svr_port_sg_enable_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_sg_enable_seq);     
                        end                                               
                        begin
                            wait(svr_port_slide_switches_seq);
                            forever begin
                                wait(svr_port_slide_switches_seq.one_sect_read);
                                svr_port_slide_switches_seq.one_sect_read = 0;
                                -> refm.allsvr_input_done;
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<16384; j++) begin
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
                            for(int j=0; j<16384; j=j+refm.ap_done_cnt) begin
                                @refm.dut2tb_ap_done;
                                #0; refm.misc_if.tb2dut_ap_continue = 0;
                            end
                        end
                    join
                end

                begin
                    for(int j=0; j<16384; j=j+refm.ap_done_cnt) @refm.ap_done_for_nexttrans;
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

            p_sequencer.svr_port_slide_switches_sqr.stop_sequences();
            p_sequencer.svr_port_leds_sqr.stop_sequences();
            p_sequencer.svr_port_sg_data_sqr.stop_sequences();
            p_sequencer.svr_port_sg_enable_sqr.stop_sequences();
            disable fork;
                                                                                                    
            starting_phase.drop_objection(this);                                                    
                                                                                                    
        endtask                                                                                     
    endclass                                                                                        
                                                                                                    
`endif                                                                                              
