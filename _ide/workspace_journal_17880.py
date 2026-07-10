# 2026-06-30T13:44:50.431590600
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

# 2026-06-30T13:44:50.431590600
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "basic_input_output-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\basic_input_output-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["basic_input_output.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/basic_input_output-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="basic_input_output")

comp = client.get_component(name="basic_input_output-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "simple_combinational_circuit-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\simple_combinational_circuit-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["simple_combinational_circuit.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/simple_combinational_circuit-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="simple_combinational_circuit")

comp = client.get_component(name="simple_combinational_circuit-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

vitis.dispose()

