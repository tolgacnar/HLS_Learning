# 2026-07-08T15:47:14.225108300
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

# 2026-07-08T15:47:14.225108300
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.create_hls_component(name = "home_alarm_system-vhls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

cfg = client.get_config_file(path="C:\Users\tolga\HLS_Learning\home_alarm_system-vhls\hls_config.cfg")

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp"])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h"])

cfg.set_values(key="tb.file", values=["home_alarm_system-tb.cpp"])

cfg.set_values(key="tb.file", values=["home_alarm_system-tb.cpp", "home_alarm_system-tb.h"])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h", "security_breach.cpp"])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h", "security_breach.cpp", "display_window.cpp"])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h", "security_breach.cpp", "display_window.cpp", "display_motion.cpp"])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h", "security_breach.cpp", "display_motion.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

cfg.set_values(key="syn.file", values=["home_alarm_system.cpp", "home_alarm_system.h", "security_breach.cpp"])

cfg.set_values(key="syn.blackbox.file", values=[])

comp = client.get_component(name="home_alarm_system-vhls")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

cfg = client.get_config_file(path="/c:/Users/tolga/HLS_Learning/home_alarm_system-vhls/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="home_alarm_system")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

vitis.dispose()

