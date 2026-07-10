# 2026-07-03T15:24:33.887287800
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "Traffic_Light_Example",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.create_hls_component(name = "Traffic_Light_Example1",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

client.delete_component(name="Traffic_Light_Example1")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\Traffic_Light_Example\hls_config.cfg")

cfg.set_values(key="syn.file", values=["rule_1.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "Untitled.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "rule_5.cpp"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "rule_5.cpp", "traffic_light"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "rule_5.cpp", "traffic_light.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/Traffic_Light_Example/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="traffic_light")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\Traffic_Light_Example\hls_config.cfg")

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "rule_5.cpp", "traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.file", values=["rule_1.cpp", "rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["rule_2.cpp", "rule_3.cpp", "rule_4.cpp", "traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["rule_3.cpp", "rule_4.cpp", "traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["rule_4.cpp", "traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["traffic_light.cpp", "traffic_light.h"])

cfg.set_values(key="syn.blackbox.file", values=[])

comp = client.get_component(name="Traffic_Light_Example")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "8_bit_adder-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\8_bit_adder-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["8_bit_adder.cpp"])

cfg.set_values(key="syn.file", values=["eightbit_adder.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/8_bit_adder-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="eightbit_adder")

comp = client.get_component(name="8_bit_adder-vhls")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\simple_combinational_circuit-vhls\hls_config.cfg")

cfg.set_values(key="tb.file", values=["simple_combinational_circuit-tb.cpp"])

cfg.set_values(key="tb.file", values=["simple_combinational_circuit-tb.cpp", "simple_combinational_circuit-tb.h"])

comp = client.get_component(name="simple_combinational_circuit-vhls")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

vitis.dispose()

