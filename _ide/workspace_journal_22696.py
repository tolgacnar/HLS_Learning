# 2026-07-04T12:15:18.824674100
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "leading_one-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\leading_one-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["../leading_one-files/leading_one.cpp", "../leading_one-files/leading_one.h"])

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/leading_one-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="leading_one")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\leading_one-vhls\hls_config.cfg")

cfg.set_values(key="tb.file", values=["../leading_one-files/leading_one-tb.cpp", "../leading_one-files/leading_one-tb.h"])

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="CO_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/leading_one-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="clock", value="20")

comp.run(operation="SYNTHESIS")

vitis.dispose()

