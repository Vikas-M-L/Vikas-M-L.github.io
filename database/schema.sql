-- StockVault Database Schema
-- MySQL Database for Stock Portfolio Management Platform

-- Create Database
CREATE DATABASE IF NOT EXISTS stockvault CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE stockvault;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    kyc_status ENUM('pending', 'verified', 'rejected') DEFAULT 'pending',
    account_type ENUM('individual', 'corporate', 'huf') DEFAULT 'individual',
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role ENUM('user', 'admin') DEFAULT 'user',
    INDEX idx_email (email),
    INDEX idx_kyc_status (kyc_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Portfolio Table
CREATE TABLE IF NOT EXISTS portfolio (
    portfolio_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    stock_symbol VARCHAR(20) NOT NULL,
    quantity DECIMAL(15, 4) NOT NULL DEFAULT 0,
    average_buy_price DECIMAL(15, 2) NOT NULL,
    current_price DECIMAL(15, 2) NOT NULL,
    total_investment DECIMAL(18, 2) NOT NULL,
    current_value DECIMAL(18, 2) NOT NULL,
    profit_loss DECIMAL(18, 2) NOT NULL,
    profit_loss_percentage DECIMAL(10, 2) NOT NULL,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_stock (user_id, stock_symbol),
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Orders Table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    stock_symbol VARCHAR(20) NOT NULL,
    order_type ENUM('buy', 'sell') NOT NULL,
    order_status ENUM('pending', 'executed', 'cancelled', 'rejected') DEFAULT 'pending',
    quantity DECIMAL(15, 4) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    execution_date TIMESTAMP NULL,
    total_amount DECIMAL(18, 2) NOT NULL,
    order_method ENUM('market', 'limit', 'stop_loss') DEFAULT 'market',
    notes TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_orders (user_id, order_date),
    INDEX idx_status (order_status),
    INDEX idx_symbol (stock_symbol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    order_id INT,
    stock_symbol VARCHAR(20) NOT NULL,
    transaction_type ENUM('buy', 'sell', 'dividend', 'deposit', 'withdrawal') NOT NULL,
    quantity DECIMAL(15, 4),
    price_per_unit DECIMAL(15, 2),
    total_amount DECIMAL(18, 2) NOT NULL,
    brokerage_fee DECIMAL(10, 2) DEFAULT 0,
    tax_amount DECIMAL(10, 2) DEFAULT 0,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_status ENUM('pending', 'completed', 'failed', 'refunded') DEFAULT 'completed',
    payment_method VARCHAR(50),
    reference_number VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE SET NULL,
    INDEX idx_user_transactions (user_id, transaction_date),
    INDEX idx_payment_status (payment_status),
    INDEX idx_transaction_type (transaction_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Stocks Table
CREATE TABLE IF NOT EXISTS stocks (
    stock_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_symbol VARCHAR(20) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    exchange VARCHAR(50) NOT NULL,
    sector VARCHAR(100),
    market_cap BIGINT,
    current_price DECIMAL(15, 2) NOT NULL,
    previous_close DECIMAL(15, 2),
    day_high DECIMAL(15, 2),
    day_low DECIMAL(15, 2),
    week_52_high DECIMAL(15, 2),
    week_52_low DECIMAL(15, 2),
    volume BIGINT,
    pe_ratio DECIMAL(10, 2),
    dividend_yield DECIMAL(5, 2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    INDEX idx_symbol (stock_symbol),
    INDEX idx_sector (sector),
    INDEX idx_exchange (exchange)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Market Data Table (Historical Data)
CREATE TABLE IF NOT EXISTS market_data (
    data_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_id INT NOT NULL,
    date DATE NOT NULL,
    open_price DECIMAL(15, 2) NOT NULL,
    high_price DECIMAL(15, 2) NOT NULL,
    low_price DECIMAL(15, 2) NOT NULL,
    close_price DECIMAL(15, 2) NOT NULL,
    volume BIGINT NOT NULL,
    adjusted_close DECIMAL(15, 2),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id) ON DELETE CASCADE,
    UNIQUE KEY unique_stock_date (stock_id, date),
    INDEX idx_stock_date (stock_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Watchlist Table
CREATE TABLE IF NOT EXISTS watchlist (
    watchlist_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    stock_symbol VARCHAR(20) NOT NULL,
    added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    alert_price DECIMAL(15, 2),
    alert_type ENUM('above', 'below', 'none') DEFAULT 'none',
    is_favorite BOOLEAN DEFAULT FALSE,
    notes TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_stock (user_id, stock_symbol),
    INDEX idx_user_watchlist (user_id),
    INDEX idx_alerts (user_id, alert_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8. Mutual Funds Table
CREATE TABLE IF NOT EXISTS mutual_funds (
    fund_id INT PRIMARY KEY AUTO_INCREMENT,
    fund_code VARCHAR(20) UNIQUE NOT NULL,
    fund_name VARCHAR(255) NOT NULL,
    fund_house VARCHAR(255) NOT NULL,
    nav DECIMAL(15, 4) NOT NULL,
    category VARCHAR(100),
    sub_category VARCHAR(100),
    risk_level ENUM('low', 'moderate', 'high', 'very_high') DEFAULT 'moderate',
    returns_1yr DECIMAL(10, 2),
    returns_3yr DECIMAL(10, 2),
    returns_5yr DECIMAL(10, 2),
    minimum_investment DECIMAL(15, 2) DEFAULT 100.00,
    expense_ratio DECIMAL(5, 2),
    aum BIGINT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    INDEX idx_fund_code (fund_code),
    INDEX idx_category (category),
    INDEX idx_risk_level (risk_level)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 9. Notifications Table
CREATE TABLE IF NOT EXISTS notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    notification_type ENUM('alert', 'order', 'transaction', 'system', 'news') NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    read_at TIMESTAMP NULL,
    action_url VARCHAR(500),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_notifications (user_id, is_read, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 10. User Sessions Table (for JWT management)
CREATE TABLE IF NOT EXISTS user_sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    token_hash VARCHAR(255) NOT NULL,
    device_info VARCHAR(255),
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_sessions (user_id, is_active),
    INDEX idx_token (token_hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Sample Data for Stocks
INSERT INTO stocks (stock_symbol, company_name, exchange, sector, market_cap, current_price, previous_close, day_high, day_low, week_52_high, week_52_low, volume, pe_ratio, dividend_yield) VALUES
('RELIANCE', 'Reliance Industries Ltd', 'NSE', 'Energy', 1500000000000, 2450.50, 2440.00, 2460.00, 2430.00, 2850.00, 2150.00, 5000000, 28.5, 0.35),
('TCS', 'Tata Consultancy Services', 'NSE', 'IT', 1200000000000, 3350.75, 3340.00, 3365.00, 3330.00, 3850.00, 3000.00, 2500000, 30.2, 1.2),
('INFY', 'Infosys Ltd', 'NSE', 'IT', 900000000000, 1450.25, 1445.00, 1460.00, 1440.00, 1780.00, 1350.00, 3000000, 25.8, 2.5),
('HDFC', 'HDFC Bank Ltd', 'NSE', 'Finance', 800000000000, 1650.00, 1645.00, 1665.00, 1635.00, 1750.00, 1400.00, 4000000, 18.5, 1.0),
('ICICIBANK', 'ICICI Bank Ltd', 'NSE', 'Finance', 700000000000, 950.50, 945.00, 960.00, 940.00, 1050.00, 850.00, 3500000, 16.8, 1.5);

-- Insert Sample Mutual Funds
INSERT INTO mutual_funds (fund_code, fund_name, fund_house, nav, category, sub_category, risk_level, returns_1yr, returns_3yr, returns_5yr, minimum_investment, expense_ratio, aum) VALUES
('MF001', 'HDFC Equity Fund - Growth', 'HDFC Mutual Fund', 875.45, 'Equity', 'Large Cap', 'high', 18.5, 15.2, 14.8, 5000.00, 1.85, 50000000000),
('MF002', 'ICICI Prudential Bluechip Fund', 'ICICI Prudential', 652.30, 'Equity', 'Large Cap', 'high', 16.8, 14.5, 13.9, 5000.00, 1.75, 45000000000),
('MF003', 'SBI Small Cap Fund', 'SBI Mutual Fund', 125.80, 'Equity', 'Small Cap', 'very_high', 25.5, 20.8, 18.5, 5000.00, 2.15, 12000000000),
('MF004', 'Aditya Birla Sun Life Balanced Advantage', 'Aditya Birla Sun Life', 345.60, 'Hybrid', 'Dynamic Asset', 'moderate', 12.5, 11.8, 11.2, 1000.00, 1.25, 28000000000),
('MF005', 'Axis Long Term Equity Fund', 'Axis Mutual Fund', 567.90, 'Equity', 'ELSS', 'high', 19.8, 16.5, 15.8, 500.00, 1.95, 32000000000);

-- Create Admin User (password: admin123)
INSERT INTO users (email, password_hash, full_name, phone_number, kyc_status, account_type, role, is_active) VALUES
('admin@stockvault.com', '$2a$10$xqYhE8h3vY9FvZ4x0q0GEOqk7LKZ3nqYhE8h3vY9FvZ4x0q0GEOqk7', 'Admin User', '+911234567890', 'verified', 'individual', 'admin', TRUE);

-- Create Sample User (password: user123)
INSERT INTO users (email, password_hash, full_name, phone_number, kyc_status, account_type, role, is_active) VALUES
('demo@stockvault.com', '$2a$10$xqYhE8h3vY9FvZ4x0q0GEOqk7LKZ3nqYhE8h3vY9FvZ4x0q0GEOqk8', 'Demo User', '+911234567891', 'verified', 'individual', 'user', TRUE);
