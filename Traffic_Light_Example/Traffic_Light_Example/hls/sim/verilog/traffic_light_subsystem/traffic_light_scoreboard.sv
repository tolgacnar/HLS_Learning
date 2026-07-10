//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
//Tool Version Limit: 2025.11
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TRAFFIC_LIGHT_SCOREBOARD__SV                                                       
    `define TRAFFIC_LIGHT_SCOREBOARD__SV                                                   
                                                                                               
    `define AUTOTB_TVOUT_ew_ew_wrapc  "../tv/rtldatafile/rtl.traffic_light.autotvout_ew.dat"
    `define AUTOTB_TVOUT_ns_ns_wrapc  "../tv/rtldatafile/rtl.traffic_light.autotvout_ns.dat"
                                                                                               
    class traffic_light_scoreboard extends uvm_component;                                        
                                                                                               
        traffic_light_reference_model refm;                                                      
                                                                                               
        typedef integer TRANS_SIZE_QUEUE_TYPE [$];                                      
        TRANS_SIZE_QUEUE_TYPE TVOUT_transaction_size_queue;                                
        int write_file_done_ew_ew;                                                          
        int write_file_done_ns_ns;                                                          
        int write_section_done_ew_ew = 0;                                                   
        int write_section_done_ns_ns = 0;                                                   
                                                                                           
        file_agent_pkg::apctrlnone_file_write_agent#(1) file_wr_port_ew_ew;
        file_agent_pkg::apctrlnone_file_write_agent#(1) file_wr_port_ns_ns;
                                                                                               
        `uvm_component_utils_begin(traffic_light_scoreboard)                                     
        `uvm_field_object(refm  , UVM_DEFAULT)                                                 
        `uvm_field_queue_int(TVOUT_transaction_size_queue, UVM_DEFAULT)                    
        `uvm_field_object(file_wr_port_ew_ew, UVM_DEFAULT)
        `uvm_field_int(write_file_done_ew_ew, UVM_DEFAULT)
        `uvm_field_int(write_section_done_ew_ew, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_ns_ns, UVM_DEFAULT)
        `uvm_field_int(write_file_done_ns_ns, UVM_DEFAULT)
        `uvm_field_int(write_section_done_ns_ns, UVM_DEFAULT)
        `uvm_component_utils_end                                                               
                                                                                               
        virtual function void build_phase(uvm_phase phase);                                    
            if (!uvm_config_db #(traffic_light_reference_model)::get(this, "", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No refm from high level")                  
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM) 
                                                                                               
            file_wr_port_ew_ew = file_agent_pkg::apctrlnone_file_write_agent#(1)::type_id::create("file_wr_port_ew_ew", this);
            file_wr_port_ns_ns = file_agent_pkg::apctrlnone_file_write_agent#(1)::type_id::create("file_wr_port_ns_ns", this);
        endfunction                                                                            
                                                                                               
        function new (string name = "", uvm_component parent = null);                        
            super.new(name, parent);                                                           
            write_file_done_ew_ew = 0;                                                          
            write_file_done_ns_ns = 0;                                                          
        endfunction                                                                            
                                                                                               
        virtual task run_phase(uvm_phase phase);                                               
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_ew_ew.config_file(   
                    `AUTOTB_TVOUT_ew_ew_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_ns_ns.config_file(   
                    `AUTOTB_TVOUT_ns_ns_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            

            fork                                                                               
                                                                                               
                forever begin
                    @refm.dut2tb_ap_done;
                    `uvm_info(this.get_full_name(), "receive dut2tb_ap_done and do axim dump", UVM_LOW)
                    file_wr_port_ew_ew.receive_ap_done();
                    file_wr_port_ns_ns.receive_ap_done();
                end                                                                            
                begin                                                                          
                    @refm.finish;                                                              
                    `uvm_info(this.get_full_name(), "receive FINISH", UVM_LOW)               
                    file_wr_port_ew_ew.wait_write_file_done();
                    file_wr_port_ns_ns.wait_write_file_done();
                end                                                                            
                begin                                                                      
                    forever begin                                                              
                        wait(write_section_done_ew_ew && write_section_done_ns_ns);                          
                        write_section_done_ew_ew = 0;                                               
                        write_section_done_ns_ns = 0;                                               
                        -> refm.allsvr_output_done;                                         
                    end                                                                        
                end                                                                        
            join                                                                               
        endtask                                                                                
                                                                                               
        virtual function void create_TVOUT_transaction_size_queue_by_depth(integer depth); 
            integer i;                                                                     
            TVOUT_transaction_size_queue.delete();                                         
            for (i = 0; i < 16; i++)                                    
                TVOUT_transaction_size_queue.push_back(depth);                             
        endfunction                                                                        
                                                                                           
        virtual function void write_svr_master_r(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port r collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_master_l(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port l collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_master_u(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port u collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_master_d(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port d collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_slave_ew(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port ew collected one pkt", UVM_DEBUG);          
            file_wr_port_ew_ew.write_TVOUT_data(tr.data[0: 0]);
            write_file_done_ew_ew = file_wr_port_ew_ew.is_write_file_done();
            write_section_done_ew_ew = file_wr_port_ew_ew.is_write_section_done();
            if(write_section_done_ew_ew) 
                `uvm_info("ew rx data done", "signal name:ew", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_ns(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port ns collected one pkt", UVM_DEBUG);          
            file_wr_port_ns_ns.write_TVOUT_data(tr.data[0: 0]);
            write_file_done_ns_ns = file_wr_port_ns_ns.is_write_file_done();
            write_section_done_ns_ns = file_wr_port_ns_ns.is_write_section_done();
            if(write_section_done_ns_ns) 
                `uvm_info("ns rx data done", "signal name:ns", UVM_MEDIUM)
        endfunction
                   
    endclass                                                                                   
                                                                                               
`endif                                                                                         
