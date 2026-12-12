#!/usr/bin/env bash

set -e

# Install Podman
sudo apt-get update
sudo apt-get -y install podman

# Create Podman group and Podman Socket use the Group
sudo groupadd -f podman
sudo usermod -aG podman dessy
sudo mkdir -p /etc/systemd/system/podman.socket.d
sudo tee /etc/systemd/system/podman.socket.d/override.conf > /dev/null << 'EOF'
[Socket]
SocketMode=0660
SocketUser=root
SocketGroup=podman
EOF

# Setup Docker's APT Repository
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update

# Download Docker Packages
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Enable and Start Docker and Podman Socket and Service
sudo systemctl enable docker.service
sudo systemctl start docker.socket
sudo systemctl enable podman.socket
sudo systemctl enable podman.service
sudo systemctl start podman.socket
sudo systemctl start podman.service

# Create Podman and Twingate Folder
mkdir podman
cd podman
mkdir twingate
mkdir pihole
mkdir nginx
mkdir lldap


