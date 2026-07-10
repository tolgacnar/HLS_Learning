# 2026-06-30T09:29:21.312636
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "basic_output2-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\basic_output2-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["basic_output2.cpp"])

comp = client.get_component(name="basic_output2-vhls")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/basic_output2-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="basic_output2")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

vitis.dispose()

