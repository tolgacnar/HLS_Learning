# 2026-07-05T14:12:43.035145900
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

