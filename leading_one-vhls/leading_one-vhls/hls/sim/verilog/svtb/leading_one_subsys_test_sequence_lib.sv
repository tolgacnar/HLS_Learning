//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef LEADING_ONE_SUBSYS_TEST_SEQUENCE_LIB__SV                                              
    `define LEADING_ONE_SUBSYS_TEST_SEQUENCE_LIB__SV                                          
                                                                                                    
    `define AUTOTB_TVIN_a_a  "../tv/cdatafile/c.leading_one.autotvin_a.dat" 
                                                                                                    
    `include "uvm_macros.svh"                                                                     
                                                                                                    
    class leading_one_subsys_test_sequence_lib extends uvm_sequence;                                
                                                                                                    
        function new (string name = "leading_one_subsys_test_sequence_lib");                      
            super.new(name);                                                                        
            `uvm_info(this.get_full_name(), "new is called", UVM_LOW)                             
        endfunction                                                                                 
                                                                                                    
        `uvm_object_utils(leading_one_subsys_test_sequence_lib)                                     
        `uvm_declare_p_sequencer(leading_one_virtual_sequencer)                                     
                                                                                                    
        virtual task body();                                                                        
            uvm_phase starting_phase;                                                               
            virtual interface misc_interface misc_if;                                               
            leading_one_reference_model refm;                                                       
                                                                                                    
            string file_queue_a [$];                                                         
            integer bitwidth_queue_a [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(9) svr_port_a_seq;            
            svr_pkg::svr_random_sequence#(9) svr_port_random_port_a_seq;

            svr_pkg::svr_slave_sequence #(5) svr_port_ap_return_seq;            


            if (!uvm_config_db#(leading_one_reference_model)::get(p_sequencer,"", "refm", refm))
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
                            bitwidth_queue_a.push_back(9);

                            `uvm_create_on(svr_port_a_seq, p_sequencer.svr_port_a_sqr);
                            svr_port_a_seq.misc_if = refm.misc_if;
                            svr_port_a_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_a_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_a_seq.finish   = refm.finish;
                            svr_port_a_seq.file_rd.config_file(file_queue_a, bitwidth_queue_a);
                            if( refm.leading_one_cfg.port_a_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_a_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_a_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_ap_return_seq, p_sequencer.svr_port_ap_return_sqr);
                            svr_port_ap_return_seq.misc_if = refm.misc_if;
                            svr_port_ap_return_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_ap_return_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_ap_return_seq.finish   = refm.finish;
                            svr_port_ap_return_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_ap_return_seq);     
                        end                                               
                        begin
                            wait(svr_port_a_seq);
                            forever begin
                                wait(svr_port_a_seq.one_sect_read);
                                svr_port_a_seq.one_sect_read = 0;
                                -> refm.allsvr_input_done;
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<512; j++) begin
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
                            for(int j=0; j<512; j=j+refm.ap_done_cnt) begin
                                @refm.dut2tb_ap_done;
                                #0; refm.misc_if.tb2dut_ap_continue = 0;
                            end
                        end
                    join
                end

                begin
                    for(int j=0; j<512; j=j+refm.ap_done_cnt) @refm.ap_done_for_nexttrans;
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
            p_sequencer.svr_port_ap_return_sqr.stop_sequences();
            disable fork;
                                                                                                    
            starting_phase.drop_objection(this);                                                    
                                                                                                    
        endtask                                                                                     
    endclass                                                                                        
                                                                                                    
`endif                                                                                              
