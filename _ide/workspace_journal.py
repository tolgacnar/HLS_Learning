# 2026-07-09T15:57:54.638289700
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

# 2026-07-09T15:57:54.638289700
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "simple_calculator-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\simple_calculator-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["simple_calculator.cpp"])

cfg.set_values(key="syn.file", values=["simple_calculator.cpp", "simple_calculator.h"])

cfg.set_values(key="tb.file", values=["simple_calculator-tb.cpp"])

cfg.set_values(key="tb.file", values=["simple_calculator-tb.cpp", "simple_calculator-tb.h"])

cfg.set_values(key="tb.file", values=["simple_calculator-tb.cpp", "simple_calculator-tb.h", "simple_calculator_software.cpp"])

cfg.set_values(key="tb.file", values=["simple_calculator-tb.cpp", "simple_calculator-tb.h", "simple_calculator_sw.cpp"])

comp = client.get_component(name="simple_calculator-vhls")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/simple_calculator-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="simple_calculator")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\simple_calculator-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["simple_calculator.cpp", "simple_calculator.h", "display_digits.cpp"])

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/simple_calculator-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="clock", value="80")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

vitis.dispose()

