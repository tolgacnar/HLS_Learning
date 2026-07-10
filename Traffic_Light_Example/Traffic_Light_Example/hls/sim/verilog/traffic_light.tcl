
log_wave -r /
set designtopgroup [add_wave_group "Design Top Signals"]
set coutputgroup [add_wave_group "C Outputs" -into $designtopgroup]
set return_group [add_wave_group return(wire) -into $coutputgroup]
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/ns -into $return_group -radix hex
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/ew -into $return_group -radix hex
set cinputgroup [add_wave_group "C Inputs" -into $designtopgroup]
set return_group [add_wave_group return(wire) -into $cinputgroup]
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/d -into $return_group -radix hex
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/u -into $return_group -radix hex
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/l -into $return_group -radix hex
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/r -into $return_group -radix hex
set resetgroup [add_wave_group "Reset" -into $designtopgroup]
add_wave /apatb_traffic_light_top/AESL_inst_traffic_light/ap_rst -into $resetgroup
set clockgroup [add_wave_group "Clock" -into $designtopgroup]
set testbenchgroup [add_wave_group "Test Bench Signals"]
set tbinternalsiggroup [add_wave_group "Internal Signals" -into $testbenchgroup]
set tb_simstatus_group [add_wave_group "Simulation Status" -into $tbinternalsiggroup]
set tb_portdepth_group [add_wave_group "Port Depth" -into $tbinternalsiggroup]
add_wave /apatb_traffic_light_top/AUTOTB_TRANSACTION_NUM -into $tb_simstatus_group -radix hex
add_wave /apatb_traffic_light_top/ready_cnt -into $tb_simstatus_group -radix hex
add_wave /apatb_traffic_light_top/done_cnt -into $tb_simstatus_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_d -into $tb_portdepth_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_ew -into $tb_portdepth_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_l -into $tb_portdepth_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_ns -into $tb_portdepth_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_r -into $tb_portdepth_group -radix hex
add_wave /apatb_traffic_light_top/LENGTH_u -into $tb_portdepth_group -radix hex
set tbcoutputgroup [add_wave_group "C Outputs" -into $testbenchgroup]
set tb_return_group [add_wave_group return(wire) -into $tbcoutputgroup]
add_wave /apatb_traffic_light_top/ns -into $tb_return_group -radix hex
add_wave /apatb_traffic_light_top/ew -into $tb_return_group -radix hex
set tbcinputgroup [add_wave_group "C Inputs" -into $testbenchgroup]
set tb_return_group [add_wave_group return(wire) -into $tbcinputgroup]
add_wave /apatb_traffic_light_top/d -into $tb_return_group -radix hex
add_wave /apatb_traffic_light_top/u -into $tb_return_group -radix hex
add_wave /apatb_traffic_light_top/l -into $tb_return_group -radix hex
add_wave /apatb_traffic_light_top/r -into $tb_return_group -radix hex
save_wave_config traffic_light.wcfg
run all

