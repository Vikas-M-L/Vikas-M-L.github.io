# StockVault Deployment Guide

This guide provides detailed instructions for deploying StockVault to various cloud platforms.

---

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Local Development Setup](#local-development-setup)
3. [Heroku Deployment](#heroku-deployment)
4. [AWS Deployment](#aws-deployment)
5. [DigitalOcean Deployment](#digitalocean-deployment)
6. [GitHub Pages (Frontend Only)](#github-pages-frontend-only)
7. [Environment Configuration](#environment-configuration)
8. [Database Migration](#database-migration)
9. [Monitoring & Maintenance](#monitoring--maintenance)

---

## Prerequisites

Before deploying, ensure you have:

- ✅ Node.js v16 or higher
- ✅ MySQL 8.0 or higher
- ✅ Git installed
- ✅ Account on chosen cloud platform
- ✅ Domain name (optional)
- ✅ SSL certificate (recommended)

---

## Local Development Setup

### 1. Clone and Setup

```bash
# Clone repository
git clone https://github.com/Vikas-M-L/Vikas-M-L.github.io.git
cd Vikas-M-L.github.io

# Install backend dependencies
cd backend
npm install

# Setup environment variables
cp .env.example .env
# Edit .env with your configuration
```

### 2. Database Setup

```bash
# Login to MySQL
mysql -u root -p

# Create database and import schema
source ../database/schema.sql
```

### 3. Start Development Server

```bash
# Start backend server
npm run dev

# In another terminal, serve frontend
cd ..
npx http-server ./ -p 8080
```

Access:
- Backend API: `http://localhost:3000`
- Frontend: `http://localhost:8080`

---

## Heroku Deployment

### Step 1: Prepare Application

Create a `Procfile` in the root directory:

```
web: cd backend && npm start
```

### Step 2: Deploy to Heroku

```bash
# Login to Heroku
heroku login

# Create new Heroku app
heroku create stockvault-app

# Add MySQL add-on
heroku addons:create jawsdb:kitefin

# Get database credentials
heroku config:get JAWSDB_URL

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=your_secret_key_here
heroku config:set FRONTEND_URL=https://your-frontend-url.com

# Deploy
git push heroku main

# Import database schema
heroku run mysql -h <host> -u <user> -p <database> < database/schema.sql
```

### Step 3: Configure Frontend

Update API URL in frontend JavaScript files:

```javascript
const API_BASE_URL = 'https://stockvault-app.herokuapp.com/api';
```

---

## AWS Deployment

### Option 1: EC2 + RDS

#### 1. Launch EC2 Instance

```bash
# Launch Ubuntu 22.04 LTS instance
# Security Group: Allow HTTP (80), HTTPS (443), SSH (22), MySQL (3306)

# SSH into instance
ssh -i your-key.pem ubuntu@your-ec2-ip

# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install MySQL client
sudo apt install -y mysql-client

# Install PM2 for process management
sudo npm install -g pm2

# Install Nginx
sudo apt install -y nginx
```

#### 2. Setup RDS Database

```bash
# Create RDS MySQL instance
# Note down: endpoint, username, password

# Connect and import schema
mysql -h your-rds-endpoint -u admin -p stockvault < database/schema.sql
```

#### 3. Deploy Application

```bash
# Clone repository
git clone https://github.com/Vikas-M-L/Vikas-M-L.github.io.git
cd Vikas-M-L.github.io/backend

# Install dependencies
npm install --production

# Configure environment
nano .env
# Add RDS credentials

# Start with PM2
pm2 start server.js --name stockvault
pm2 save
pm2 startup
```

#### 4. Configure Nginx

```bash
sudo nano /etc/nginx/sites-available/stockvault
```

Add configuration:

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        root /home/ubuntu/Vikas-M-L.github.io;
        index index.html;
        try_files $uri $uri/ =404;
    }

    location /api {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

Enable site:

```bash
sudo ln -s /etc/nginx/sites-available/stockvault /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

#### 5. Setup SSL with Let's Encrypt

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com
```

### Option 2: Elastic Beanstalk

```bash
# Install EB CLI
pip install awsebcli

# Initialize EB application
eb init -p node.js stockvault

# Create environment
eb create stockvault-env

# Configure environment variables
eb setenv NODE_ENV=production JWT_SECRET=your_secret

# Deploy
eb deploy
```

---

## DigitalOcean Deployment

### Option 1: App Platform

1. **Create App**
   - Go to DigitalOcean App Platform
   - Connect GitHub repository
   - Select branch: `main`

2. **Configure Build**
   - Build Command: `cd backend && npm install`
   - Run Command: `cd backend && npm start`

3. **Add Database**
   - Create Managed MySQL Database
   - Note credentials

4. **Set Environment Variables**
   ```
   NODE_ENV=production
   DB_HOST=${db.HOSTNAME}
   DB_USER=${db.USERNAME}
   DB_PASSWORD=${db.PASSWORD}
   DB_NAME=${db.DATABASE}
   JWT_SECRET=your_secret
   ```

5. **Deploy**
   - Click "Deploy"

### Option 2: Droplet

```bash
# Create Ubuntu 22.04 Droplet
# SSH into droplet
ssh root@your-droplet-ip

# Follow EC2 setup steps above
```

---

## GitHub Pages (Frontend Only)

### 1. Configure Repository

Enable GitHub Pages:
- Repository Settings → Pages
- Source: Deploy from branch
- Branch: `main` / (root)

### 2. Update API URLs

Update all API calls to point to deployed backend:

```javascript
// frontend/js/auth.js
const API_BASE_URL = 'https://your-backend-url.com/api';
```

### 3. Deploy

```bash
git add .
git commit -m "Deploy to GitHub Pages"
git push origin main
```

Access at: `https://username.github.io`

### 4. Custom Domain (Optional)

1. Add CNAME file:
```bash
echo "yourdomain.com" > CNAME
git add CNAME
git commit -m "Add custom domain"
git push
```

2. Configure DNS:
   - Add A records pointing to GitHub Pages IPs
   - Or add CNAME record pointing to `username.github.io`

---

## Environment Configuration

### Production Environment Variables

```env
# Server
NODE_ENV=production
PORT=3000
FRONTEND_URL=https://your-domain.com

# Database (Use managed database credentials)
DB_HOST=your-db-host
DB_USER=your-db-user
DB_PASSWORD=your-secure-password
DB_NAME=stockvault

# JWT (Generate strong secret)
JWT_SECRET=generate-a-very-long-random-string-here
JWT_EXPIRY=7d

# API Keys
ALPHA_VANTAGE_API_KEY=your-api-key

# Email
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-password

# Payment Gateway
PAYMENT_API_KEY=your-payment-key
PAYMENT_API_SECRET=your-payment-secret
```

### Security Best Practices

1. **Never commit .env files**
2. **Use environment variables** for all secrets
3. **Generate strong JWT secrets**:
   ```bash
   node -e "console.log(require('crypto').randomBytes(64).toString('hex'))"
   ```
4. **Enable HTTPS** in production
5. **Use strong database passwords**
6. **Enable firewall** rules
7. **Regular security updates**

---

## Database Migration

### Backup Database

```bash
# Export database
mysqldump -h localhost -u root -p stockvault > backup.sql

# With compression
mysqldump -h localhost -u root -p stockvault | gzip > backup.sql.gz
```

### Restore Database

```bash
# Import database
mysql -h your-host -u user -p stockvault < backup.sql

# From compressed backup
gunzip < backup.sql.gz | mysql -h your-host -u user -p stockvault
```

### Automated Backups

Create a backup script:

```bash
#!/bin/bash
# backup.sh

DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backups"
DB_NAME="stockvault"

mysqldump -h localhost -u root -p${DB_PASSWORD} ${DB_NAME} | gzip > ${BACKUP_DIR}/backup_${DATE}.sql.gz

# Delete backups older than 30 days
find ${BACKUP_DIR} -name "backup_*.sql.gz" -mtime +30 -delete
```

Add to crontab:

```bash
# Run daily at 2 AM
0 2 * * * /path/to/backup.sh
```

---

## Monitoring & Maintenance

### Health Check Endpoint

The application includes a health check endpoint:

```bash
curl https://your-app.com/health
```

### Application Monitoring

1. **PM2 Monitoring**
   ```bash
   pm2 monit
   pm2 logs stockvault
   pm2 status
   ```

2. **Setup PM2 Plus** (optional)
   ```bash
   pm2 link your-secret-key your-public-key
   ```

### Log Management

```bash
# View logs
pm2 logs stockvault

# Clear logs
pm2 flush

# Configure log rotation
pm2 install pm2-logrotate
pm2 set pm2-logrotate:max_size 10M
```

### Performance Monitoring

Use tools like:
- **New Relic** - Application performance monitoring
- **Datadog** - Infrastructure monitoring
- **CloudWatch** (AWS) - Logs and metrics
- **PM2 Plus** - Node.js monitoring

### Auto-restart on Crash

```bash
# PM2 automatically restarts crashed processes
pm2 startup
pm2 save
```

### SSL Certificate Renewal

```bash
# Certbot auto-renews certificates
# Test renewal
sudo certbot renew --dry-run

# Force renewal
sudo certbot renew
```

---

## Scaling Considerations

### Horizontal Scaling

1. **Load Balancer**
   - AWS: Application Load Balancer
   - DigitalOcean: Load Balancer
   - Nginx: As reverse proxy

2. **Multiple Instances**
   ```bash
   pm2 start server.js -i max
   ```

### Database Scaling

1. **Read Replicas** for read-heavy workloads
2. **Connection Pooling** (already configured)
3. **Query Optimization**
4. **Caching** (Redis/Memcached)

### CDN Integration

Use CDN for static assets:
- **CloudFront** (AWS)
- **Cloudflare**
- **Fastly**

---

## Troubleshooting

### Common Issues

1. **Database Connection Failed**
   - Check credentials in .env
   - Verify database is running
   - Check firewall rules

2. **Port Already in Use**
   ```bash
   # Find process using port
   lsof -i :3000
   # Kill process
   kill -9 <PID>
   ```

3. **CORS Errors**
   - Update FRONTEND_URL in .env
   - Check CORS configuration in server.js

4. **JWT Token Errors**
   - Verify JWT_SECRET is set
   - Check token expiry settings

### Logs

```bash
# Application logs
pm2 logs stockvault

# Nginx logs
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log

# System logs
sudo journalctl -u nginx
```

---

## Support

For deployment issues:
- Email: support@stockvault.com
- Documentation: https://github.com/Vikas-M-L/Vikas-M-L.github.io

---

## Deployment Checklist

- [ ] Backend deployed and running
- [ ] Database configured and populated
- [ ] Frontend deployed
- [ ] Environment variables configured
- [ ] SSL certificate installed
- [ ] Domain name configured
- [ ] Health check passing
- [ ] Monitoring setup
- [ ] Backup system configured
- [ ] Security headers configured
- [ ] API rate limiting enabled
- [ ] Error tracking setup
- [ ] Documentation updated
- [ ] Team notified

---

<div align="center">

**StockVault Deployment Guide**

Made with ❤️ by the StockVault Team

</div>
