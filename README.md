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
helm upgrade --install gluelb oci://ghcr.io/glueops/charts/gluelb \
  --version 0.3.0 --set image.tag=v0.3.0@sha256:ca67fa6bb92196a4660c9debb4ce2d059c0a080c8e6afb16fb70b412e52fe365 \
  --kube-context k3d-captain --namespace glueops-core-gluelb --create-namespace -f - <<'VALUES'
zone: gluelb-edges.glueopshosted.com
default: true
namespaces:
  - glueops-core-public-traefik
  - glueops-core-platform-traefik
VALUES
```
