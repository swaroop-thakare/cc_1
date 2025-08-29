#!/bin/bash

# QuickPay Deployment Script
# This script deploys the QuickPay application

echo "🚀 Deploying QuickPay..."

# Navigate to project directory
cd /var/www/quickpay

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install --production

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd ../frontend
npm install

# Build frontend for production
echo "🔨 Building frontend..."
npm run build

# Copy built frontend to backend public directory
echo "📁 Copying frontend build to backend..."
cd ../backend
mkdir -p public
cp -r ../frontend/dist/* public/

# Create environment file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cat > .env << EOF
PORT=3000
MONGODB_URI=mongodb://localhost:27017/quickpay
JWT_SECRET=your_jwt_secret_here
NODE_ENV=production
EOF
    echo "⚠️  Please update the .env file with your actual configuration!"
fi

# Start application with PM2
echo "🚀 Starting application with PM2..."
pm2 delete quickpay-backend 2>/dev/null || true
pm2 start index.js --name "quickpay-backend" --env production

# Save PM2 configuration
pm2 save

# Setup PM2 to start on boot
pm2 startup

echo "✅ Deployment completed!"
echo "🌐 Your application should be running on http://your-ec2-ip:3000"
echo "📊 Check PM2 status with: pm2 status"
echo "📋 View logs with: pm2 logs quickpay-backend"
