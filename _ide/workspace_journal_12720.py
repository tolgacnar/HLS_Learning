# 2026-07-04T17:55:29.968766800
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="8_bit_adder-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

