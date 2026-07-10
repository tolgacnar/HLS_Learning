# 2026-07-04T18:07:16.072482300
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

