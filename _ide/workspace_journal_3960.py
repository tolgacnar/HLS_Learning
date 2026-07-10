# 2026-07-05T13:10:20.315340100
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Learning")

comp = client.get_component(name="leading_one-vhls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

vitis.dispose()

