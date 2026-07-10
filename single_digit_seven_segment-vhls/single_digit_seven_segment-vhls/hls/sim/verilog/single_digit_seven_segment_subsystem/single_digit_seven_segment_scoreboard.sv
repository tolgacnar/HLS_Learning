//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef SINGLE_DIGIT_SEVEN_SEGMENT_SCOREBOARD__SV                                                       
    `define SINGLE_DIGIT_SEVEN_SEGMENT_SCOREBOARD__SV                                                   
                                                                                               
    `define AUTOTB_TVOUT_code7segment_code7segment_wrapc  "../tv/rtldatafile/rtl.single_digit_seven_segment.autotvout_code7segment.dat"
    `define AUTOTB_TVOUT_anods_anods_wrapc  "../tv/rtldatafile/rtl.single_digit_seven_segment.autotvout_anods.dat"
                                                                                               
    class single_digit_seven_segment_scoreboard extends uvm_component;                                        
                                                                                               
        single_digit_seven_segment_reference_model refm;                                                      
                                                                                               
        typedef integer TRANS_SIZE_QUEUE_TYPE [$];                                      
        TRANS_SIZE_QUEUE_TYPE TVOUT_transaction_size_queue;                                
        int write_file_done_code7segment_code7segment;                                                          
        int write_file_done_anods_anods;                                                          
        int write_section_done_code7segment_code7segment = 0;                                                   
        int write_section_done_anods_anods = 0;                                                   
                                                                                           
        file_agent_pkg::apctrlnone_file_write_agent#(8) file_wr_port_code7segment_code7segment;
        file_agent_pkg::apctrlnone_file_write_agent#(4) file_wr_port_anods_anods;
                                                                                               
        `uvm_component_utils_begin(single_digit_seven_segment_scoreboard)                                     
        `uvm_field_object(refm  , UVM_DEFAULT)                                                 
        `uvm_field_queue_int(TVOUT_transaction_size_queue, UVM_DEFAULT)                    
        `uvm_field_object(file_wr_port_code7segment_code7segment, UVM_DEFAULT)
        `uvm_field_int(write_file_done_code7segment_code7segment, UVM_DEFAULT)
        `uvm_field_int(write_section_done_code7segment_code7segment, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_anods_anods, UVM_DEFAULT)
        `uvm_field_int(write_file_done_anods_anods, UVM_DEFAULT)
        `uvm_field_int(write_section_done_anods_anods, UVM_DEFAULT)
        `uvm_component_utils_end                                                               
                                                                                               
        virtual function void build_phase(uvm_phase phase);                                    
            if (!uvm_config_db #(single_digit_seven_segment_reference_model)::get(this, "", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No refm from high level")                  
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM) 
                                                                                               
            file_wr_port_code7segment_code7segment = file_agent_pkg::apctrlnone_file_write_agent#(8)::type_id::create("file_wr_port_code7segment_code7segment", this);
            file_wr_port_anods_anods = file_agent_pkg::apctrlnone_file_write_agent#(4)::type_id::create("file_wr_port_anods_anods", this);
        endfunction                                                                            
                                                                                               
        function new (string name = "", uvm_component parent = null);                        
            super.new(name, parent);                                                           
            write_file_done_code7segment_code7segment = 0;                                                          
            write_file_done_anods_anods = 0;                                                          
        endfunction                                                                            
                                                                                               
        virtual task run_phase(uvm_phase phase);                                               
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_code7segment_code7segment.config_file(   
                    `AUTOTB_TVOUT_code7segment_code7segment_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_anods_anods.config_file(   
                    `AUTOTB_TVOUT_anods_anods_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            

            fork                                                                               
                                                                                               
                forever begin
                    @refm.dut2tb_ap_done;
                    `uvm_info(this.get_full_name(), "receive dut2tb_ap_done and do axim dump", UVM_LOW)
                    file_wr_port_code7segment_code7segment.receive_ap_done();
                    file_wr_port_anods_anods.receive_ap_done();
                end                                                                            
                begin                                                                          
                    @refm.finish;                                                              
                    `uvm_info(this.get_full_name(), "receive FINISH", UVM_LOW)               
                    file_wr_port_code7segment_code7segment.wait_write_file_done();
                    file_wr_port_anods_anods.wait_write_file_done();
                end                                                                            
                begin                                                                      
                    forever begin                                                              
                        wait(write_section_done_code7segment_code7segment && write_section_done_anods_anods);                          
                        write_section_done_code7segment_code7segment = 0;                                               
                        write_section_done_anods_anods = 0;                                               
                        -> refm.allsvr_output_done;                                         
                    end                                                                        
                end                                                                        
            join                                                                               
        endtask                                                                                
                                                                                               
        virtual function void create_TVOUT_transaction_size_queue_by_depth(integer depth); 
            integer i;                                                                     
            TVOUT_transaction_size_queue.delete();                                         
            for (i = 0; i < 1; i++)                                    
                TVOUT_transaction_size_queue.push_back(depth);                             
        endfunction                                                                        
                                                                                           
        virtual function void write_svr_master_digit(svr_transfer#(8) tr);
            `uvm_info(this.get_full_name(), "port digit collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_slave_code7segment(svr_transfer#(8) tr);
            `uvm_info(this.get_full_name(), "port code7segment collected one pkt", UVM_DEBUG);          
            file_wr_port_code7segment_code7segment.write_TVOUT_data(tr.data[7: 0]);
            write_file_done_code7segment_code7segment = file_wr_port_code7segment_code7segment.is_write_file_done();
            write_section_done_code7segment_code7segment = file_wr_port_code7segment_code7segment.is_write_section_done();
            if(write_section_done_code7segment_code7segment) 
                `uvm_info("code7segment rx data done", "signal name:code7segment", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_anods(svr_transfer#(4) tr);
            `uvm_info(this.get_full_name(), "port anods collected one pkt", UVM_DEBUG);          
            file_wr_port_anods_anods.write_TVOUT_data(tr.data[3: 0]);
            write_file_done_anods_anods = file_wr_port_anods_anods.is_write_file_done();
            write_section_done_anods_anods = file_wr_port_anods_anods.is_write_section_done();
            if(write_section_done_anods_anods) 
                `uvm_info("anods rx data done", "signal name:anods", UVM_MEDIUM)
        endfunction
                   
    endclass                                                                                   
                                                                                               
`endif                                                                                         
