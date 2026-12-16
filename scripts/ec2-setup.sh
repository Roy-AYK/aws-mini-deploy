#!/usr/bin/env bash
# Run on Amazon Linux 2023 after SSH login.
set -euo pipefail

sudo dnf update -y
sudo dnf install -y docker git
sudo systemctl enable --now docker
sudo usermod -aG docker "${USER}"

echo "Docker installed. Log out/in (or new SSH session), then:"
echo "  cd ~/aws-mini-deploy"
echo "  docker compose -f docker-compose.ec2.yml up --build -d"
echo "  curl http://127.0.0.1:8000/api/health"
