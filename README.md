# k3d

## Requirements

### You need a Server

- Create one using the slackbot in `#developer-workspaces` or provision your own ad-hoc Server on a cloud of your choice

- Clone your captain
- `cd` into your _captain_
  
Run:
```bash
k3d cluster delete captain || true && docker network rm k3d-glueops-net || true && docker network create --driver bridge --opt com.docker.network.driver.mtu=1400 k3d-glueops-net && curl https://raw.githubusercontent.com/GlueOps/k3d/main/k3d-config.yaml -o k3d-config.yaml && k3d cluster create --config k3d-config.yaml && bash <(curl -sL https://raw.githubusercontent.com/GlueOps/k3d/main/add-machineid.sh)
```

Run the request for new chisel nodes and then take the output to run against your k3ds cluster: https://tools.glueopshosted.rocks/docs#/default/create_chisel_nodes_v1_chisel_post

## Notes

- The cluster runs one server with embedded etcd, tuned like [GlueKube](https://github.com/GlueOps/GlueKube). To defragment it, run `k3d-etcd-defrag` in a codespace.
- `add-machineid.sh` also pins each node's IP, because etcd only starts on the IP it was created with. Without it, the API may not come back after a VM reboot. It needs Docker 29.1 or newer, which new codespaces have.
- The kernel tuning (sysctls) comes from the codespace VM, not from here. On your own server, set it up yourself: see [`developer-setup.sh`](https://github.com/GlueOps/codespaces/blob/main/developer-setup.sh).
