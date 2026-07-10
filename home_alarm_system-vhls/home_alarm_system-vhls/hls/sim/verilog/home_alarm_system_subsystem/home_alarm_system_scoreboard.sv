//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HOME_ALARM_SYSTEM_SCOREBOARD__SV                                                       
    `define HOME_ALARM_SYSTEM_SCOREBOARD__SV                                                   
                                                                                               
    `define AUTOTB_TVOUT_leds_leds_wrapc  "../tv/rtldatafile/rtl.home_alarm_system.autotvout_leds.dat"
    `define AUTOTB_TVOUT_sg_data_sg_data_wrapc  "../tv/rtldatafile/rtl.home_alarm_system.autotvout_sg_data.dat"
    `define AUTOTB_TVOUT_sg_enable_sg_enable_wrapc  "../tv/rtldatafile/rtl.home_alarm_system.autotvout_sg_enable.dat"
                                                                                               
    class home_alarm_system_scoreboard extends uvm_component;                                        
                                                                                               
        home_alarm_system_reference_model refm;                                                      
                                                                                               
        typedef integer TRANS_SIZE_QUEUE_TYPE [$];                                      
        TRANS_SIZE_QUEUE_TYPE TVOUT_transaction_size_queue;                                
        int write_file_done_leds_leds;                                                          
        int write_file_done_sg_data_sg_data;                                                          
        int write_file_done_sg_enable_sg_enable;                                                          
        int write_section_done_leds_leds = 0;                                                   
        int write_section_done_sg_data_sg_data = 0;                                                   
        int write_section_done_sg_enable_sg_enable = 0;                                                   
                                                                                           
        file_agent_pkg::apctrlnone_file_write_agent#(16) file_wr_port_leds_leds;
        file_agent_pkg::apctrlnone_file_write_agent#(8) file_wr_port_sg_data_sg_data;
        file_agent_pkg::apctrlnone_file_write_agent#(4) file_wr_port_sg_enable_sg_enable;
                                                                                               
        `uvm_component_utils_begin(home_alarm_system_scoreboard)                                     
        `uvm_field_object(refm  , UVM_DEFAULT)                                                 
        `uvm_field_queue_int(TVOUT_transaction_size_queue, UVM_DEFAULT)                    
        `uvm_field_object(file_wr_port_leds_leds, UVM_DEFAULT)
        `uvm_field_int(write_file_done_leds_leds, UVM_DEFAULT)
        `uvm_field_int(write_section_done_leds_leds, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_sg_data_sg_data, UVM_DEFAULT)
        `uvm_field_int(write_file_done_sg_data_sg_data, UVM_DEFAULT)
        `uvm_field_int(write_section_done_sg_data_sg_data, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_sg_enable_sg_enable, UVM_DEFAULT)
        `uvm_field_int(write_file_done_sg_enable_sg_enable, UVM_DEFAULT)
        `uvm_field_int(write_section_done_sg_enable_sg_enable, UVM_DEFAULT)
        `uvm_component_utils_end                                                               
                                                                                               
        virtual function void build_phase(uvm_phase phase);                                    
            if (!uvm_config_db #(home_alarm_system_reference_model)::get(this, "", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No refm from high level")                  
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM) 
                                                                                               
            file_wr_port_leds_leds = file_agent_pkg::apctrlnone_file_write_agent#(16)::type_id::create("file_wr_port_leds_leds", this);
            file_wr_port_sg_data_sg_data = file_agent_pkg::apctrlnone_file_write_agent#(8)::type_id::create("file_wr_port_sg_data_sg_data", this);
            file_wr_port_sg_enable_sg_enable = file_agent_pkg::apctrlnone_file_write_agent#(4)::type_id::create("file_wr_port_sg_enable_sg_enable", this);
        endfunction                                                                            
                                                                                               
        function new (string name = "", uvm_component parent = null);                        
            super.new(name, parent);                                                           
            write_file_done_leds_leds = 0;                                                          
            write_file_done_sg_data_sg_data = 0;                                                          
            write_file_done_sg_enable_sg_enable = 0;                                                          
        endfunction                                                                            
                                                                                               
        virtual task run_phase(uvm_phase phase);                                               
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_leds_leds.config_file(   
                    `AUTOTB_TVOUT_leds_leds_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_sg_data_sg_data.config_file(   
                    `AUTOTB_TVOUT_sg_data_sg_data_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_sg_enable_sg_enable.config_file(   
                    `AUTOTB_TVOUT_sg_enable_sg_enable_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            

            fork                                                                               
                                                                                               
                forever begin
                    @refm.dut2tb_ap_done;
                    `uvm_info(this.get_full_name(), "receive dut2tb_ap_done and do axim dump", UVM_LOW)
                    file_wr_port_leds_leds.receive_ap_done();
                    file_wr_port_sg_data_sg_data.receive_ap_done();
                    file_wr_port_sg_enable_sg_enable.receive_ap_done();
                end                                                                            
                begin                                                                          
                    @refm.finish;                                                              
                    `uvm_info(this.get_full_name(), "receive FINISH", UVM_LOW)               
                    file_wr_port_leds_leds.wait_write_file_done();
                    file_wr_port_sg_data_sg_data.wait_write_file_done();
                    file_wr_port_sg_enable_sg_enable.wait_write_file_done();
                end                                                                            
                begin                                                                      
                    forever begin                                                              
                        wait(write_section_done_leds_leds && write_section_done_sg_data_sg_data && write_section_done_sg_enable_sg_enable);                          
                        write_section_done_leds_leds = 0;                                               
                        write_section_done_sg_data_sg_data = 0;                                               
                        write_section_done_sg_enable_sg_enable = 0;                                               
                        -> refm.allsvr_output_done;                                         
                    end                                                                        
                end                                                                        
            join                                                                               
        endtask                                                                                
                                                                                               
        virtual function void create_TVOUT_transaction_size_queue_by_depth(integer depth); 
            integer i;                                                                     
            TVOUT_transaction_size_queue.delete();                                         
            for (i = 0; i < 16384; i++)                                    
                TVOUT_transaction_size_queue.push_back(depth);                             
        endfunction                                                                        
                                                                                           
        virtual function void write_svr_master_slide_switches(svr_transfer#(16) tr);
            `uvm_info(this.get_full_name(), "port slide_switches collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_slave_leds(svr_transfer#(16) tr);
            `uvm_info(this.get_full_name(), "port leds collected one pkt", UVM_DEBUG);          
            file_wr_port_leds_leds.write_TVOUT_data(tr.data[15: 0]);
            write_file_done_leds_leds = file_wr_port_leds_leds.is_write_file_done();
            write_section_done_leds_leds = file_wr_port_leds_leds.is_write_section_done();
            if(write_section_done_leds_leds) 
                `uvm_info("leds rx data done", "signal name:leds", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_sg_data(svr_transfer#(8) tr);
            `uvm_info(this.get_full_name(), "port sg_data collected one pkt", UVM_DEBUG);          
            file_wr_port_sg_data_sg_data.write_TVOUT_data(tr.data[7: 0]);
            write_file_done_sg_data_sg_data = file_wr_port_sg_data_sg_data.is_write_file_done();
            write_section_done_sg_data_sg_data = file_wr_port_sg_data_sg_data.is_write_section_done();
            if(write_section_done_sg_data_sg_data) 
                `uvm_info("sg_data rx data done", "signal name:sg_data", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_sg_enable(svr_transfer#(4) tr);
            `uvm_info(this.get_full_name(), "port sg_enable collected one pkt", UVM_DEBUG);          
            file_wr_port_sg_enable_sg_enable.write_TVOUT_data(tr.data[3: 0]);
            write_file_done_sg_enable_sg_enable = file_wr_port_sg_enable_sg_enable.is_write_file_done();
            write_section_done_sg_enable_sg_enable = file_wr_port_sg_enable_sg_enable.is_write_section_done();
            if(write_section_done_sg_enable_sg_enable) 
                `uvm_info("sg_enable rx data done", "signal name:sg_enable", UVM_MEDIUM)
        endfunction
                   
    endclass                                                                                   
                                                                                               
`endif                                                                                         
