# 2026-06-29T20:12:38.399558700
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/basic_output-vhls/hls_config.cfg")

cfg.set_value(key="part", value="xc7a35tcpg236-1")

comp = client.get_component(name="basic_output-vhls")
comp.run(operation="PACKAGE")

comp.run(operation="PACKAGE")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "basic_output1-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

client.delete_component(name="basic_output-vhls")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\basic_output1-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["basic_output1.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/basic_output1-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="basic_output1")

comp = client.get_component(name="basic_output1-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

vitis.dispose()

