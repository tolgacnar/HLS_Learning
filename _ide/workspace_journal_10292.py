# 2026-07-05T14:48:11.674094500
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

comp = client.create_hls_component(name = "conditional_statement_exercise-02-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\conditional_statement_exercise-02-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["conditional_statement_exercise-01.cpp"])

cfg.set_values(key="syn.file", values=["conditional_statement_exercise-01.cpp", "conditional_statement_exercise-01.h"])

comp = client.create_hls_component(name = "single_digit_seven_segment-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

vitis.dispose()

