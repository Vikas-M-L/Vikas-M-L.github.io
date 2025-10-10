# StockVault - Comprehensive Stock Portfolio Management Platform

<div align="center">

![StockVault Logo](https://img.shields.io/badge/StockVault-Portfolio%20Management-blue?style=for-the-badge)

**A modern, full-stack web application for stock portfolio management and trading**

[![Node.js](https://img.shields.io/badge/Node.js-16+-green?style=flat-square)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-4.18-lightgrey?style=flat-square)](https://expressjs.com/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=flat-square)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-purple?style=flat-square)](https://getbootstrap.com/)

</div>

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Architecture](#architecture)
- [Installation](#installation)
- [Configuration](#configuration)
- [Database Setup](#database-setup)
- [API Documentation](#api-documentation)
- [Frontend Structure](#frontend-structure)
- [Security Features](#security-features)
- [Deployment](#deployment)
- [Contributing](#contributing)
- [License](#license)

---

## 🎯 Overview

StockVault is a comprehensive stock portfolio management and trading platform inspired by leading fintech apps like Groww, Zerodha, and Robinhood. It provides users with real-time market data, advanced analytics, secure trading capabilities, and an intuitive user interface for managing their investments.

### Key Objectives

- **User-Friendly Interface**: Modern, responsive design with smooth animations and intuitive navigation
- **Real-Time Data**: Live market updates, price alerts, and instant notifications
- **Comprehensive Analytics**: Detailed portfolio tracking, P&L reports, and performance metrics
- **Secure Trading**: Bank-grade security with JWT authentication and encrypted transactions
- **Scalable Architecture**: Built with modern technologies for growth and reliability

---

## ✨ Features

### 1. **User Management**
- ✅ User registration and login with JWT authentication
- ✅ Profile management with editable details
- ✅ KYC status tracking
- ✅ Role-based access control (User/Admin)
- ✅ Secure password hashing with bcrypt

### 2. **Portfolio Management**
- 📊 Real-time holdings tracker for stocks and mutual funds
- 💰 Dynamic portfolio value and P&L metrics
- 📈 Asset allocation visualization with charts
- 🔍 Filtering, sorting, and drill-down views
- 📉 Historical performance tracking

### 3. **Order Management System**
- 🛒 Buy/sell order placement with confirmation
- ✏️ Order modification and cancellation
- 📋 Live order status tracking
- 📜 Detailed order history
- ⚡ Quick order execution

### 4. **Transaction Processing**
- 💳 Complete transaction records
- 🔍 Advanced filtering and search
- 💵 Brokerage and tax calculations
- 📄 PDF receipt generation
- 💰 Payment gateway integration

### 5. **Market Data Visualization**
- 📊 Real-time stock ticker with animations
- 📈 Historical price charts (Chart.js)
- 📉 Candlestick patterns
- 🏦 Market indices (NIFTY, SENSEX)
- 📰 News feed integration
- 🔎 Advanced stock screener

### 6. **Watchlist & Alerts**
- ⭐ Custom watchlists
- 🔔 Price alerts and notifications
- 📱 Multi-channel notifications (Email/SMS)
- 💫 Favorite stocks tracking
- 📊 Comparison grids

### 7. **Reports & Analytics**
- 📊 Portfolio performance reports
- 📈 Profit/loss analysis
- 💰 Tax and dividend reports
- 📉 Investment trends
- 📄 Data export (PDF/CSV)

### 8. **Admin Dashboard**
- 🎛️ System-wide analytics
- 👥 User management
- 📊 Transaction monitoring
- 🔒 Compliance reporting
- 📈 Interactive charts and summaries

---

## 🛠 Technology Stack

### Frontend
- **HTML5, CSS3** - Modern semantic markup and styling
- **Bootstrap 5** - Responsive UI framework
- **JavaScript (ES6+)** - Modern JavaScript features
- **Chart.js** - Interactive data visualization
- **AJAX/Fetch API** - Asynchronous data loading

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web application framework
- **MySQL** - Relational database
- **JWT** - JSON Web Tokens for authentication
- **Bcrypt** - Password hashing
- **Express Validator** - Input validation
- **Helmet** - Security middleware
- **CORS** - Cross-origin resource sharing
- **Morgan** - HTTP request logger
- **Compression** - Response compression

### APIs & Integration
- **Alpha Vantage** - Market data API
- **Yahoo Finance** - Alternative market data
- **Nodemailer** - Email notifications
- **Payment Gateway** - Transaction processing

### Development Tools
- **Nodemon** - Auto-restart during development
- **Git** - Version control
- **npm** - Package management

---

## 🏗 Architecture

### System Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Client Layer                          │
│  (HTML, CSS, JavaScript, Bootstrap)                      │
└────────────────────┬────────────────────────────────────┘
                     │
                     │ HTTP/HTTPS
                     │
┌────────────────────▼────────────────────────────────────┐
│                 API Layer (Express.js)                   │
│  ┌──────────┬──────────┬──────────┬──────────┐         │
│  │  Auth    │ Portfolio│  Orders  │  Market  │         │
│  │  Routes  │  Routes  │  Routes  │  Routes  │         │
│  └──────────┴──────────┴──────────┴──────────┘         │
└────────────────────┬────────────────────────────────────┘
                     │
                     │ SQL Queries
                     │
┌────────────────────▼────────────────────────────────────┐
│              Database Layer (MySQL)                      │
│  ┌─────────┬──────────┬────────┬────────────────┐      │
│  │  Users  │ Portfolio│ Orders │  Transactions  │      │
│  ├─────────┼──────────┼────────┼────────────────┤      │
│  │ Stocks  │  Market  │Watchlist│ Notifications │      │
│  │         │   Data   │        │                │      │
│  └─────────┴──────────┴────────┴────────────────┘      │
└─────────────────────────────────────────────────────────┘
```

### Database Schema

The application uses **10 interconnected tables**:

1. **users** - User accounts and authentication
2. **portfolio** - User stock holdings
3. **orders** - Buy/sell orders
4. **transactions** - Financial transactions
5. **stocks** - Stock information
6. **market_data** - Historical price data
7. **watchlist** - User watchlists and alerts
8. **mutual_funds** - Mutual fund information
9. **notifications** - User notifications
10. **user_sessions** - JWT session management

---

## 📦 Installation

### Prerequisites

- **Node.js** (v16 or higher)
- **MySQL** (v8.0 or higher)
- **npm** (comes with Node.js)
- **Git**

### Step-by-Step Installation

1. **Clone the Repository**
```bash
git clone https://github.com/Vikas-M-L/Vikas-M-L.github.io.git
cd Vikas-M-L.github.io
```

2. **Install Backend Dependencies**
```bash
cd backend
npm install
```

3. **Configure Environment Variables**
```bash
cp .env.example .env
# Edit .env with your configuration
```

4. **Set Up Database**
```bash
mysql -u root -p < ../database/schema.sql
```

5. **Start the Backend Server**
```bash
# Development mode with auto-restart
npm run dev

# Production mode
npm start
```

6. **Access the Frontend**
```bash
# Open index.html in your browser or use a local server
# For development, you can use:
npx http-server ../ -p 8080
```

The backend API will be available at `http://localhost:3000`
The frontend will be available at `http://localhost:8080`

---

## ⚙️ Configuration

### Environment Variables

Create a `.env` file in the `backend` directory:

```env
# Server
NODE_ENV=development
PORT=3000
FRONTEND_URL=http://localhost:8080

# Database
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=stockvault

# JWT
JWT_SECRET=your_super_secret_key_here
JWT_EXPIRY=7d

# Market Data API
ALPHA_VANTAGE_API_KEY=your_api_key

# Email (Gmail example)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASSWORD=your_app_password
EMAIL_FROM=noreply@stockvault.com

# SMS (Twilio example)
SMS_PROVIDER=twilio
SMS_ACCOUNT_SID=your_account_sid
SMS_AUTH_TOKEN=your_auth_token
SMS_FROM_NUMBER=+1234567890

# Payment Gateway
PAYMENT_GATEWAY=razorpay
PAYMENT_API_KEY=your_key
PAYMENT_API_SECRET=your_secret
```

---

## 🗄 Database Setup

### Quick Setup

```bash
# Login to MySQL
mysql -u root -p

# Run the schema file
source database/schema.sql
```

### Manual Setup

1. Create the database:
```sql
CREATE DATABASE stockvault CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE stockvault;
```

2. Import the schema:
```sql
source database/schema.sql
```

3. Verify installation:
```sql
SHOW TABLES;
SELECT * FROM stocks LIMIT 5;
```

### Sample Data

The schema includes:
- **5 sample stocks** (RELIANCE, TCS, INFY, HDFC, ICICIBANK)
- **5 sample mutual funds**
- **Admin account** (email: admin@stockvault.com, password: admin123)
- **Demo user** (email: demo@stockvault.com, password: user123)

---

## 📚 API Documentation

### Authentication Endpoints

#### Register User
```http
POST /api/auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "full_name": "John Doe",
  "phone_number": "+911234567890"
}
```

#### Login User
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

#### Get Profile
```http
GET /api/auth/profile
Authorization: Bearer <token>
```

### Portfolio Endpoints

#### Get User Portfolio
```http
GET /api/portfolio
Authorization: Bearer <token>
```

#### Get Portfolio Summary
```http
GET /api/portfolio/summary
Authorization: Bearer <token>
```

### Order Endpoints

#### Place Order
```http
POST /api/orders
Authorization: Bearer <token>
Content-Type: application/json

{
  "stock_symbol": "RELIANCE",
  "order_type": "buy",
  "quantity": 10,
  "price": 2450.50
}
```

#### Get User Orders
```http
GET /api/orders
Authorization: Bearer <token>
```

### Stock Endpoints

#### Get All Stocks
```http
GET /api/stocks
```

#### Search Stocks
```http
GET /api/stocks/search?q=reliance
```

#### Get Stock Details
```http
GET /api/stocks/RELIANCE
```

### Watchlist Endpoints

#### Get Watchlist
```http
GET /api/watchlist
Authorization: Bearer <token>
```

#### Add to Watchlist
```http
POST /api/watchlist
Authorization: Bearer <token>
Content-Type: application/json

{
  "stock_symbol": "TCS",
  "alert_price": 3500.00,
  "alert_type": "above"
}
```

---

## 🎨 Frontend Structure

```
frontend/
├── css/
│   ├── style.css          # Main styles
│   └── animations.css     # Animation styles
├── js/
│   ├── main.js           # Main JavaScript
│   ├── auth.js           # Authentication logic
│   └── dashboard.js      # Dashboard functionality
├── pages/
│   ├── login.html        # Login page
│   ├── register.html     # Registration page
│   ├── dashboard.html    # User dashboard
│   ├── portfolio.html    # Portfolio management
│   ├── orders.html       # Order management
│   ├── markets.html      # Market data
│   └── about.html        # About page
└── images/               # Image assets
```

---

## 🔒 Security Features

### Implemented Security Measures

1. **Authentication & Authorization**
   - JWT-based authentication
   - Secure password hashing with bcrypt (10 rounds)
   - Session management
   - Role-based access control

2. **Data Protection**
   - SQL injection prevention (parameterized queries)
   - XSS protection (input sanitization)
   - CSRF protection
   - Helmet.js security headers

3. **API Security**
   - Rate limiting (100 requests per 15 minutes)
   - CORS configuration
   - Request validation
   - Error handling

4. **Database Security**
   - Foreign key constraints
   - Indexes for performance
   - Data validation
   - Encrypted connections

---

## 🚀 Deployment

### Deployment Options

#### 1. Heroku Deployment

```bash
# Install Heroku CLI
# Login to Heroku
heroku login

# Create app
heroku create stockvault-app

# Add MySQL addon
heroku addons:create jawsdb:kitefin

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=your_secret

# Deploy
git push heroku main
```

#### 2. AWS Deployment

- **EC2** for hosting the Node.js application
- **RDS** for MySQL database
- **S3** for static file storage
- **CloudFront** for CDN
- **Route 53** for DNS

#### 3. DigitalOcean

- Use App Platform or Droplets
- Set up managed MySQL database
- Configure environment variables

### Frontend Deployment

The frontend can be deployed on:
- **GitHub Pages** (current setup)
- **Netlify**
- **Vercel**
- **AWS S3 + CloudFront**

---

## 📈 Usage Guide

### For Users

1. **Getting Started**
   - Register for an account
   - Complete KYC verification
   - Add funds to your account

2. **Trading**
   - Browse available stocks
   - Analyze trends and charts
   - Place buy/sell orders
   - Track your orders

3. **Portfolio Management**
   - View your holdings
   - Monitor P&L
   - Analyze performance
   - Generate reports

4. **Watchlist**
   - Add stocks to watchlist
   - Set price alerts
   - Track favorites
   - Compare stocks

### For Admins

1. **Dashboard**
   - Monitor system metrics
   - View user analytics
   - Track transactions

2. **User Management**
   - Manage user accounts
   - Review KYC submissions
   - Handle support tickets

3. **Reports**
   - Generate compliance reports
   - Export transaction data
   - Monitor system health

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👥 Team

- **Developer**: StockVault Team
- **Contact**: support@stockvault.com
- **Website**: https://vikasml.me

---

## 🙏 Acknowledgments

- Inspired by Groww, Zerodha, and Robinhood
- Bootstrap team for the excellent UI framework
- Node.js and Express.js communities
- MySQL for robust database management
- All open-source contributors

---

## 📞 Support

For support, email support@stockvault.com or join our community forum.

---

<div align="center">

**Made with ❤️ in India**

[Website](https://vikasml.me) • [Documentation](docs/) • [Report Bug](issues) • [Request Feature](issues)

</div>