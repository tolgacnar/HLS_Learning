# 2026-06-30T15:58:30.932832100
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="basic_input_output-vhls")
comp.run(operation="SYNTHESIS")

comp = client.get_component(name="simple_combinational_circuit-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

comp = client.get_component(name="simple_combinational_circuit-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

