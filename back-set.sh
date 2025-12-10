#!/bin/bash
# =========================================
# 🧰 Backend Dev Environment Setup Script
# Works on: Linux Mint / Ubuntu
# Author: Mr Whyte (Boss Mode 😎)
# =========================================

set -e

echo "🚀 Starting Backend Development Environment Setup..."

# -----------------------------
# Update & Basic Tools
# -----------------------------
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl wget build-essential software-properties-common apt-transport-https ca-certificates gnupg lsb-release

# -----------------------------
# Node.js + npm + nvm
# -----------------------------
if ! command -v node &> /dev/null; then
  echo "📦 Installing Node.js (via NVM)..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
  export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  nvm install --lts
else
  echo "✅ Node.js already installed."
fi

# -----------------------------
# Python + pip
# -----------------------------
sudo apt install -y python3 python3-pip python3-venv
echo "🐍 Python setup complete."

# -----------------------------
# Docker + Compose
# -----------------------------
if ! command -v docker &> /dev/null; then
  echo "🐳 Installing Docker..."
  sudo apt remove docker docker-engine docker.io containerd runc -y || true
  curl -fsSL https://get.docker.com -o get-docker.sh
  sudo sh get-docker.sh
  sudo usermod -aG docker $USER
  rm get-docker.sh
  echo "✅ Docker installed."
else
  echo "🐳 Docker already installed."
fi

if ! command -v docker-compose &> /dev/null; then
  echo "🔧 Installing Docker Compose..."
  sudo apt install docker-compose -y
fi

# -----------------------------
# Databases (PostgreSQL, MongoDB, Redis)
# -----------------------------
#echo "📚 Installing PostgreSQL..."
#sudo apt install -y postgresql postgresql-contrib

#echo "🍃 Installing MongoDB..."
#wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo gpg --dearmor -o /usr/share/keyrings/mongodb-archive-keyring.gpg
#echo "deb [signed-by=/usr/share/keyrings/mongodb-archive-keyring.gpg] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list
#sudo apt update && sudo apt install -y mongodb-org
#sudo systemctl enable mongod --now

echo "⚡ Installing Redis..."
sudo apt install -y redis-server
sudo systemctl enable redis-server --now

# -----------------------------
# Extra utilities
# -----------------------------
sudo apt install -y jq tmux htop unzip zip

echo "🎯 Setup Complete!"
echo "Logout and log back in to apply Docker group changes."
echo "✨ Happy coding, Mr Whyte."


