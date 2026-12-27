# k3d

## Requirements

### You need a Server

- Create one using the slackbot in `#developer-workspaces` or provision your own ad-hoc Server on a cloud of your choice

- Clone your captain
- `cd` into your _captain_
  
Run:
```bash
k3d cluster delete captain || true && docker network rm k3d-glueops-net || true && docker network create --driver bridge --opt com.docker.network.driver.mtu=1400 k3d-glueops-net && curl https://raw.githubusercontent.com/GlueOps/k3d/main/k3d-config.yaml -o k3d-config.yaml && k3d cluster create --config k3d-config.yaml && bash <(curl -sL https://raw.githubusercontent.com/GlueOps/k3d/main/add-machineid.sh) && helm upgrade --install gluelb oci://ghcr.repo.gpkg.io/glueops/charts/gluelb --version 0.5.2 --set image.tag=v0.5.2@sha256:66ab3601ded77d1571caf2c7a064ac62a0cfe58703fd039d78d6d90d68505fb0 --set image.repository=ghcr.repo.gpkg.io/glueops/gluelb --kube-context k3d-captain --namespace glueops-core-gluelb --create-namespace --set zone=gluelb-edges.glueopshosted.com --set default=true --set 'namespaces={glueops-core-public-traefik,glueops-core-platform-traefik}'
```

This also installs [GlueLB](https://github.com/GlueOps/gluelb), which gives the cluster's load balancers public addresses. It uses our shared edges, which allow captains under `onglueops.com` and `onglueops.rocks`. To use [your own edges](https://github.com/GlueOps/gluelb/blob/main/docs/run-an-edge.md), change `zone`; you need at least two, one per load balancer.

## Notes

- The nodes are tainted like a real cluster: the control plane and the platform nodes (agents 1 to 3). Your own apps run on agents 0 and 4, unless they tolerate a taint.
- The cluster runs one server with embedded etcd, tuned like [GlueKube](https://github.com/GlueOps/GlueKube). To defragment it, run `k3d-etcd-defrag` in a codespace.
- `add-machineid.sh` also pins each node's IP, because etcd only starts on the IP it was created with. Without it, the API may not come back after a VM reboot. It needs Docker 29.1 or newer, which new codespaces have.
- The kernel tuning (sysctls) comes from the codespace VM, not from here. On your own server, set it up yourself: see [`developer-setup.sh`](https://github.com/GlueOps/codespaces/blob/main/developer-setup.sh).
