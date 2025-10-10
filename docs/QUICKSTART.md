# StockVault - Quick Start Guide

Get StockVault up and running in 10 minutes!

---

## 🚀 Quick Installation

### Prerequisites

Ensure you have installed:
- Node.js (v16+)
- MySQL (v8.0+)
- npm
- Git

### Step 1: Clone Repository

```bash
git clone https://github.com/Vikas-M-L/Vikas-M-L.github.io.git
cd Vikas-M-L.github.io
```

### Step 2: Setup Database

```bash
# Login to MySQL
mysql -u root -p

# Import database schema
source database/schema.sql

# Exit MySQL
exit
```

This creates:
- Database: `stockvault`
- 10 tables with relationships
- Sample data (5 stocks, 5 mutual funds)
- Test accounts (admin & demo user)

### Step 3: Configure Backend

```bash
cd backend

# Install dependencies
npm install

# Create environment file
cp .env.example .env

# Edit .env file
nano .env
```

Update these values in `.env`:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=stockvault
JWT_SECRET=your_secret_key
```

### Step 4: Start Backend Server

```bash
# Development mode (with auto-restart)
npm run dev

# Or production mode
npm start
```

Server will start on `http://localhost:3000`

### Step 5: Access Frontend

Open a new terminal:

```bash
# Navigate to root directory
cd ..

# Serve frontend
npx http-server ./ -p 8080
```

Or simply open `index.html` in your browser.

Frontend will be available at `http://localhost:8080`

---

## 🧪 Test the Application

### Test Accounts

**Demo User:**
- Email: `demo@stockvault.com`
- Password: `user123`

**Admin User:**
- Email: `admin@stockvault.com`
- Password: `admin123`

### Test API Endpoints

```bash
# Health check
curl http://localhost:3000/health

# Register new user
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "full_name": "Test User",
    "phone_number": "+911234567890"
  }'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "demo@stockvault.com",
    "password": "user123"
  }'

# Get stocks
curl http://localhost:3000/api/stocks
```

---

## 📱 Navigate the Application

### Frontend Pages

1. **Landing Page** (`index.html`)
   - Features overview
   - Market statistics
   - Call-to-action buttons

2. **Login Page** (`frontend/pages/login.html`)
   - User authentication
   - Remember me option
   - Password visibility toggle

3. **Register Page** (`frontend/pages/register.html`)
   - New user registration
   - Form validation
   - Terms and conditions

4. **Markets Page** (`frontend/pages/markets.html`)
   - Market indices (NIFTY, SENSEX)
   - Top stocks listing
   - Real-time prices

5. **About Page** (`frontend/pages/about.html`)
   - Company information
   - Mission and vision
   - Contact details

### API Endpoints

Full API documentation: [docs/API.md](docs/API.md)

**Authentication:**
- `POST /api/auth/register` - Register user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get profile

**Portfolio:**
- `GET /api/portfolio` - Get holdings
- `GET /api/portfolio/summary` - Get summary

**Orders:**
- `POST /api/orders` - Place order
- `GET /api/orders` - Get orders

**Stocks:**
- `GET /api/stocks` - List stocks
- `GET /api/stocks/search` - Search stocks
- `GET /api/stocks/:symbol` - Stock details

---

## 🎨 Features Overview

### Implemented Features

✅ **User Authentication**
- JWT-based authentication
- Secure password hashing
- Session management

✅ **Database**
- 10 interconnected tables
- Sample data included
- Foreign key relationships

✅ **API Backend**
- RESTful API design
- Input validation
- Error handling
- Rate limiting
- Security headers

✅ **Frontend UI**
- Responsive design (Bootstrap 5)
- Modern animations
- Mobile-friendly
- Clean, intuitive interface

✅ **Security**
- SQL injection prevention
- XSS protection
- CORS configuration
- Rate limiting
- Helmet.js security headers

---

## 🔧 Common Commands

### Backend

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Start production server
npm start

# Run tests (if configured)
npm test
```

### Database

```bash
# Backup database
mysqldump -u root -p stockvault > backup.sql

# Restore database
mysql -u root -p stockvault < backup.sql

# Connect to database
mysql -u root -p stockvault
```

### Frontend

```bash
# Serve with http-server
npx http-server ./ -p 8080

# Or use any static file server
python3 -m http.server 8080
```

---

## 📚 Project Structure

```
Vikas-M-L.github.io/
├── index.html                  # Landing page
├── CNAME                       # Custom domain
├── README.md                   # Documentation
├── .gitignore                  # Git ignore rules
│
├── backend/                    # Backend application
│   ├── server.js              # Main server file
│   ├── package.json           # Dependencies
│   ├── .env.example           # Environment template
│   │
│   ├── config/                # Configuration
│   │   └── database.js        # Database config
│   │
│   ├── controllers/           # Business logic
│   │   └── auth.controller.js
│   │
│   ├── middleware/            # Middleware
│   │   └── auth.js           # Authentication
│   │
│   ├── routes/                # API routes
│   │   ├── auth.routes.js
│   │   ├── portfolio.routes.js
│   │   ├── order.routes.js
│   │   └── ...
│   │
│   └── utils/                 # Utilities
│       └── jwt.js            # JWT helper
│
├── frontend/                  # Frontend application
│   ├── css/                   # Stylesheets
│   │   ├── style.css         # Main styles
│   │   └── animations.css    # Animations
│   │
│   ├── js/                    # JavaScript
│   │   ├── main.js          # Main script
│   │   └── auth.js          # Auth logic
│   │
│   ├── pages/                 # HTML pages
│   │   ├── login.html
│   │   ├── register.html
│   │   ├── markets.html
│   │   └── about.html
│   │
│   └── images/               # Image assets
│
├── database/                  # Database files
│   └── schema.sql            # Database schema
│
└── docs/                      # Documentation
    ├── API.md                # API documentation
    ├── DEPLOYMENT.md         # Deployment guide
    └── QUICKSTART.md         # This file
```

---

## 🐛 Troubleshooting

### Database Connection Error

**Problem:** Cannot connect to database

**Solution:**
1. Check MySQL is running: `sudo systemctl status mysql`
2. Verify credentials in `.env`
3. Ensure database exists: `mysql -u root -p -e "SHOW DATABASES;"`

### Port Already in Use

**Problem:** Port 3000 is already in use

**Solution:**
```bash
# Find process
lsof -i :3000

# Kill process
kill -9 <PID>

# Or change port in .env
PORT=3001
```

### Module Not Found

**Problem:** Cannot find module 'xyz'

**Solution:**
```bash
# Reinstall dependencies
cd backend
rm -rf node_modules
npm install
```

### CORS Error

**Problem:** CORS policy blocking requests

**Solution:**
Update `FRONTEND_URL` in backend `.env`:
```env
FRONTEND_URL=http://localhost:8080
```

---

## 🆘 Getting Help

### Resources

- **Documentation**: [README.md](../README.md)
- **API Docs**: [docs/API.md](API.md)
- **Deployment**: [docs/DEPLOYMENT.md](DEPLOYMENT.md)

### Support

- **Email**: support@stockvault.com
- **GitHub Issues**: [Report Issue](https://github.com/Vikas-M-L/Vikas-M-L.github.io/issues)

---

## ✅ Next Steps

After basic setup:

1. **Explore the Application**
   - Test all pages
   - Try API endpoints
   - Review database structure

2. **Customize**
   - Update branding
   - Modify colors/styles
   - Add custom features

3. **Deploy**
   - Follow [DEPLOYMENT.md](DEPLOYMENT.md)
   - Choose cloud platform
   - Configure domain

4. **Enhance**
   - Add real market data integration
   - Implement charts
   - Build complete dashboard
   - Add payment gateway

---

## 🎓 Learning Resources

### Technologies Used

- **Node.js**: https://nodejs.org/docs
- **Express.js**: https://expressjs.com/
- **MySQL**: https://dev.mysql.com/doc/
- **Bootstrap 5**: https://getbootstrap.com/docs/
- **JWT**: https://jwt.io/introduction

### Tutorials

- REST API development
- MySQL database design
- JWT authentication
- Bootstrap responsive design

---

<div align="center">

**You're all set! 🎉**

Start building your stock portfolio management platform!

[Documentation](../README.md) • [API Reference](API.md) • [Deployment Guide](DEPLOYMENT.md)

</div>
