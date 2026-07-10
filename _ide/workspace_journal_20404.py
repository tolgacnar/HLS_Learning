# 2026-07-05T17:44:13.941601800
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\single_digit_seven_segment-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["single_digit_seven_segment"])

cfg.set_values(key="syn.file", values=["single_digit_seven_segment.cpp"])

cfg.set_values(key="syn.file", values=["single_digit_seven_segment.cpp", "single_digit_seven_segment.h"])

cfg.set_values(key="tb.file", values=["single_digit_seven_segment-tb.cpp"])

cfg.set_values(key="tb.file", values=["single_digit_seven_segment-tb.cpp", "single_digit_seven_segment-tb.h"])

comp = client.get_component(name="single_digit_seven_segment-vhls")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/single_digit_seven_segment-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="single_digit_seven_segment")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

