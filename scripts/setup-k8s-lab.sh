#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Installing docker and kubectl from Arch official repos..."
sudo pacman -S --needed docker kubectl

echo "[2/4] Installing k3d (rancher-k3d-bin) from AUR..."
yay -S --needed rancher-k3d-bin

echo "[3/4] Enabling and starting the Docker service..."
sudo systemctl enable --now docker

echo "[4/4] Adding $USER to the docker group (so you can run docker/k3d without sudo)..."
sudo usermod -aG docker "$USER"

echo ""
echo "Installed versions:"
docker --version
kubectl version --client
k3d --version
echo ""
echo "Done! Run 'newgrp docker' (or open a new terminal after relogging) before creating your first k3d cluster."
