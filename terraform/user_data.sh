#!/bin/bash

set -euxo pipefail

# Install Docker
dnf install -y docker

# Enable and start Docker
systemctl enable --now docker

# Allow ec2-user to run Docker
usermod -aG docker ec2-user

# Enable and start AWS SSM Agent
systemctl enable --now amazon-ssm-agent

# Verify Docker installation
docker --version

# Verify Docker service
systemctl is-active docker

# Verify SSM Agent
systemctl is-active amazon-ssm-agent

echo "Server initialization completed successfully"

