#!/bin/bash

# QuickPay EC2 Setup Script
# This script sets up the environment for running QuickPay on EC2

echo "🚀 Setting up QuickPay on EC2..."

# Update system packages
echo "📦 Updating system packages..."
sudo yum update -y

# Install Node.js 20.x
echo "📥 Installing Node.js 20.x..."
curl -fsSL https://rpm.nodesource.com/setup_20.x | sudo bash -
sudo yum install -y nodejs

# Install PM2 globally for process management
echo "📥 Installing PM2..."
sudo npm install -g pm2

# Install nginx for reverse proxy
echo "📥 Installing nginx..."
sudo yum install -y nginx

# Start and enable nginx
echo "🚀 Starting nginx..."
sudo systemctl start nginx
sudo systemctl enable nginx

# Install git if not present
echo "📥 Installing git..."
sudo yum install -y git

# Create application directory
echo "📁 Creating application directory..."
sudo mkdir -p /var/www/quickpay
sudo chown -R $USER:$USER /var/www/quickpay

echo "✅ EC2 setup completed!"
echo "📋 Next steps:"
echo "1. Clone your repository to /var/www/quickpay"
echo "2. Run: cd /var/www/quickpay"
echo "3. Run: ./deploy.sh"
