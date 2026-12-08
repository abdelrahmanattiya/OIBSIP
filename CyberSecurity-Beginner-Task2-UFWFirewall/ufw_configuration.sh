#!/bin/bash

set -e

echo "Configuring UFW Firewall..."

sudo ufw allow ssh
sudo ufw deny http
sudo ufw allow https
sudo ufw deny 8080/tcp

sudo ufw --force enable

echo "Firewall rules applied successfully!"
sudo ufw status verbose
