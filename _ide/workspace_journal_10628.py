# 2026-07-03T18:41:11.356002700
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/simple_combinational_circuit-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="cosim.wave_debug", value="1")

cfg.set_value(section="hls", key="cosim.trace_level", value="all")

comp = client.get_component(name="simple_combinational_circuit-vhls")
comp.run(operation="CO_SIMULATION")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\Traffic_Light_Example\hls_config.cfg")

cfg.set_values(key="tb.file", values=["traffic_light-tb.cpp"])

cfg.set_values(key="tb.file", values=["traffic_light-tb.cpp", "traffic_light-tb.h"])

comp = client.get_component(name="Traffic_Light_Example")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/Traffic_Light_Example/hls_config.cfg")

cfg.set_value(section="hls", key="cosim.tool", value="xsim")

cfg.set_value(section="hls", key="cosim.wave_debug", value="1")

comp.run(operation="CO_SIMULATION")

cfg.set_value(section="hls", key="cosim.wave_debug", value="0")

cfg.set_value(section="hls", key="cosim.trace_level", value="none")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

vitis.dispose()

