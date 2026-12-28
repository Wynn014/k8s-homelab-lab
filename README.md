# k8s-homelab-lab

Simple hands-on Kubernetes lab using Docker, k3d, and kubectl with starter manifests and setup scripts.

## Overview

This lab runs a local 3-node Kubernetes cluster named `homelab-lab` with k3d. k3d starts Kubernetes inside Docker, so you can practice on one Arch Linux laptop without a cloud account.

The cluster has 1 server node and 2 agent nodes, which makes 3 nodes in total. The starter manifests walk through the first steps: run one nginx Pod, scale it with a 3-replica Deployment, and put a Service in front of it.

## What is inside

- `scripts/setup-k8s-lab.sh`: installs Docker, kubectl, and k3d on Arch Linux
- `manifests/01-nginx-pod.yaml`: one Pod named `my-first-nginx` running `nginx:alpine` on port 80
- `manifests/02-nginx-deployment.yaml`: a Deployment with 3 nginx replicas, useful for learning scaling and self-healing
- `manifests/03-nginx-service.yaml`: a ClusterIP Service and a NodePort Service for the nginx Pods

## Quick start

Install the tools:

```bash
bash scripts/setup-k8s-lab.sh
newgrp docker
```

Create the 3-node cluster:

```bash
k3d cluster create homelab-lab --servers 1 --agents 2
kubectl get nodes
```

Deploy the first Pod:

```bash
kubectl apply -f manifests/01-nginx-pod.yaml
kubectl get pods
```

Deploy the 3-replica Deployment:

```bash
kubectl apply -f manifests/02-nginx-deployment.yaml
kubectl get deployments
kubectl get pods
```

To see self-healing, delete one Deployment Pod and watch Kubernetes create a replacement:

```bash
kubectl delete pod -l app=nginx --field-selector=status.phase=Running
kubectl get pods
```

The standalone Pod `my-first-nginx` is not replaced if you delete it. A Deployment keeps the replica count.

Deploy the Services:

```bash
kubectl apply -f manifests/03-nginx-service.yaml
kubectl get services
```

Open nginx in a browser with port forwarding:

```bash
kubectl port-forward pod/my-first-nginx 8080:80
```

Then visit http://localhost:8080

You can also forward the ClusterIP Service:

```bash
kubectl port-forward service/nginx-service 8080:80
```

Delete the cluster when you are done:

```bash
k3d cluster delete homelab-lab
```

## Setup script walkthrough

1. The script stops right away if any command fails, so a broken step does not continue.
2. It installs Docker and kubectl from the official Arch Linux repositories.
3. It installs k3d from the AUR with yay.
4. It enables Docker and starts it now.
5. It adds your user to the docker group, then reminds you to open a new session before creating a cluster.

## Checks

GitHub Actions runs `bash -n` on the setup script and loads every YAML file in `manifests/` to confirm it parses.
