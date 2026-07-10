# 2026-06-28T14:49:44.842797500
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

client.delete_component(name="lev_test")

comp = client.create_hls_component(name = "hls_component",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\hls_component\hls_config.cfg")

cfg.set_values(key="syn.file", values=["dct.c"])

comp = client.get_component(name="hls_component")
comp.run(operation="C_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/hls_component/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="dct.c")

comp.run(operation="C_SIMULATION")

cfg.set_value(section="hls", key="syn.top", value="dct")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

vitis.dispose()

