# QuickPay EC2 Deployment Guide

This guide will help you deploy QuickPay on an AWS EC2 instance.

## Prerequisites

- AWS EC2 instance (Amazon Linux 2 recommended)
- Security group with ports 22 (SSH), 80 (HTTP), and 443 (HTTPS) open
- Domain name (optional but recommended)

## Step 1: Launch EC2 Instance

1. Launch an EC2 instance with Amazon Linux 2 AMI
2. Choose instance type: t2.micro (free tier) or t3.small for production
3. Configure security group:
   - SSH (22) from your IP
   - HTTP (80) from anywhere
   - HTTPS (443) from anywhere (if using SSL)

## Step 2: Connect to EC2 Instance

```bash
ssh -i your-key.pem ec2-user@your-ec2-public-ip
```

## Step 3: Run Setup Script

```bash
# Download and run the setup script
curl -O https://raw.githubusercontent.com/your-repo/quickpay/main/ec2-setup.sh
chmod +x ec2-setup.sh
./ec2-setup.sh
```

## Step 4: Clone Repository

```bash
cd /var/www/quickpay
git clone https://github.com/your-username/quickpay.git .
```

## Step 5: Configure Environment

```bash
cd backend
nano .env
```

Update the `.env` file with your configuration:

```env
PORT=3000
MONGODB_URI=mongodb://your-mongodb-uri
JWT_SECRET=your-secure-jwt-secret
NODE_ENV=production
```

## Step 6: Deploy Application

```bash
cd /var/www/quickpay
chmod +x deploy.sh
./deploy.sh
```

## Step 7: Configure Nginx

```bash
# Copy nginx configuration
sudo cp nginx.conf /etc/nginx/conf.d/quickpay.conf

# Test nginx configuration
sudo nginx -t

# Restart nginx
sudo systemctl restart nginx
```

## Step 8: Setup MongoDB (Optional)

If you want to run MongoDB locally:

```bash
# Install MongoDB
sudo yum install -y mongodb-org

# Start MongoDB
sudo systemctl start mongod
sudo systemctl enable mongod
```

## Step 9: SSL Certificate (Optional)

For HTTPS, install Certbot:

```bash
sudo yum install -y certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com
```

## Monitoring and Management

### Check Application Status
```bash
pm2 status
pm2 logs quickpay-backend
```

### Restart Application
```bash
pm2 restart quickpay-backend
```

### Update Application
```bash
cd /var/www/quickpay
git pull
./deploy.sh
```

## Troubleshooting

### Check Logs
```bash
# PM2 logs
pm2 logs quickpay-backend

# Nginx logs
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log

# System logs
sudo journalctl -u nginx
```

### Common Issues

1. **Port 3000 not accessible**: Check if the application is running with `pm2 status`
2. **Nginx not serving**: Check nginx status with `sudo systemctl status nginx`
3. **MongoDB connection issues**: Verify MongoDB URI in `.env` file

## Security Considerations

1. Update JWT_SECRET to a strong random string
2. Use environment variables for sensitive data
3. Keep your EC2 instance updated
4. Consider using AWS RDS for MongoDB instead of local installation
5. Set up proper firewall rules
6. Use HTTPS in production

## Performance Optimization

1. Enable gzip compression (already configured in nginx.conf)
2. Use CDN for static assets
3. Implement caching strategies
4. Monitor application performance with PM2
5. Consider using AWS CloudFront for global distribution
