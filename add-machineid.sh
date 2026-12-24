#!/bin/bash

# k3d nodes don't have machine id and it must be added
containers=$(docker ps --filter "name=k3d" --format "{{.Names}}")

for container in $containers; do
    echo "Setting /etc/machine-id for $container..."
    unique_id=$(openssl rand -hex 16)
    docker exec $container sh -c "echo $unique_id > /etc/machine-id"
done

# Docker hands out IPs in start order, so a VM reboot can move them, and etcd only starts on the IP
# it was created with. Reconnecting each node with its current IP makes that IP permanent.
for node in $(docker ps --filter "label=k3d.cluster=captain" --format "{{.Names}}"); do
    network=$(docker inspect "$node" --format '{{index .Config.Labels "k3d.cluster.network"}}')
    ip=$(docker inspect "$node" --format "{{(index .NetworkSettings.Networks \"$network\").IPAddress}}")
    echo "Pinning $node to $ip..."
    docker network disconnect "$network" "$node" && docker network connect --ip "$ip" "$network" "$node" ||
        { echo "error: couldn't pin $node to $ip; recreate the cluster" >&2; exit 1; }
done

echo "Done."
