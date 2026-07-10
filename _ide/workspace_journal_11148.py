# 2026-07-05T14:31:04.548636400
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="8_bit_adder-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

