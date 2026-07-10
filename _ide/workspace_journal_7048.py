# 2026-06-28T18:40:55.675948200
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/hls_component/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="dct.c")

comp = client.get_component(name="hls_component")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\hls_component\hls_config.cfg")

cfg.set_values(key="syn.file", values=["dct.c", "dct.h"])

comp.run(operation="SYNTHESIS")

cfg.set_values(key="tb.file", values=["dct_tb.cpp"])

cfg.set_values(key="tb.file", values=["dct_tb.c"])

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/hls_component/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="dct")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\hls_component\hls_config.cfg")

cfg.set_values(key="syn.file", values=["dct.cpp", "dct.h"])

cfg.set_values(key="tb.file", values=["dct_tb.cpp"])

comp.run(operation="SYNTHESIS")

client.delete_component(name="hls_component")

comp = client.create_hls_component(name = "basic_output-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\basic_output-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["basic_output.cpp"])

cfg.set_values(key="tb.file", values=["basic_output_tb.cpp"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/basic_output-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="basic_output")

comp = client.get_component(name="basic_output-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

vitis.dispose()

