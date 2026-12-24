# k3d

## Requirements

### You need a Server

- Create one using the slackbot in `#developer-workspaces` or provision your own ad-hoc Server on a cloud of your choice

- Clone your captain
- `cd` into your _captain_
  
Run:
```bash
k3d cluster delete captain || true && docker network rm k3d-glueops-net || true && docker network create --driver bridge --opt com.docker.network.driver.mtu=1400 k3d-glueops-net && curl https://raw.githubusercontent.com/GlueOps/k3d/main/k3d-config.yaml -o k3d-config.yaml && k3d cluster create --config k3d-config.yaml && bash <(curl -sL https://raw.githubusercontent.com/GlueOps/k3d/main/add-machineid.sh) && helm upgrade --install gluelb oci://ghcr.io/glueops/charts/gluelb --version 0.5.1 --set image.tag=v0.5.1@sha256:360c123301a09cee384793e19b951a2c067e1add50d7c184a5c97f930dbb63e7 --kube-context k3d-captain --namespace glueops-core-gluelb --create-namespace --set zone=gluelb-edges.glueopshosted.com --set default=true --set 'namespaces={glueops-core-public-traefik,glueops-core-platform-traefik}'
```

This also installs [GlueLB](https://github.com/GlueOps/gluelb), which gives the cluster's load balancers public addresses. It uses our shared edges, which allow captains under `onglueops.com` and `onglueops.rocks`. To use [your own edges](https://github.com/GlueOps/gluelb/blob/main/docs/run-an-edge.md), change `zone`; you need at least two, one per load balancer.
