# 2026-06-28T13:20:31.666488500
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "lev_test",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\lev_test\hls_config.cfg")

cfg.set_values(key="syn.file", values=["basic1_output.cpp"])

cfg.set_values(key="syn.file", values=[])

cfg.set_values(key="syn.blackbox.file", values=[])

comp = client.get_component(name="lev_test")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

cfg.set_values(key="syn.file", values=["simple.cpp"])

cfg.set_values(key="syn.file", values=["simple.cpp", "Untitled.h"])

cfg.set_values(key="syn.file", values=["simple.cpp", "simple.h"])

cfg.set_values(key="tb.file", values=["simple_tb.cpp"])

comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/lev_test/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="simple")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

vitis.dispose()

