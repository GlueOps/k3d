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

Install [GlueLB](https://github.com/GlueOps/gluelb), which gives the cluster's load balancers public addresses. It uses our shared edges, which allow captains under `onglueops.com` and `onglueops.rocks`. To use [your own edges](https://github.com/GlueOps/gluelb/blob/main/docs/run-an-edge.md), change `zone`; you need at least two, one per load balancer.
```bash
helm upgrade --install gluelb oci://ghcr.io/glueops/charts/gluelb --version 0.2.1 \
  --kube-context k3d-captain --namespace glueops-core-gluelb --create-namespace -f - <<'VALUES'
zone: gluelb-edges.glueopshosted.com
default: true
namespaces:
  - glueops-core-public-traefik
  - glueops-core-platform-traefik
image:
  tag: v0.2.1@sha256:879ba2ee6ad88eff8c44263b96dc464f66a7caa087360428e995c9d3df3ada2d # change together with --version
VALUES
```
