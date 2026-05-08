import subprocess
import json
import os

terraform_dir = os.path.join(os.path.dirname(__file__), "..", "terraform-config")
inventory_path = os.path.join(os.path.dirname(__file__), "..", "ansible", "inventory", "hosts.ini")

result = subprocess.run(
    ["terraform", "output", "-json"],
    cwd=terraform_dir,
    capture_output=True,
    text=True,
    check=True,
)

ips = json.loads(result.stdout)["public_ips"]["value"]

groups = {
    "dev":   ips[0:2],
    "stage": ips[2:4],
    "prod":  ips[4:6],
}

with open(inventory_path, "w") as f:
    for group, hosts in groups.items():
        f.write(f"[{group}]\n")
        for ip in hosts:
            f.write(f"{ip}\n")

print(f"Inventory written to {inventory_path}")
