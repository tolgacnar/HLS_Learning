# 2026-07-05T13:38:06.976213100
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

