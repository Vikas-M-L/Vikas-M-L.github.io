# StockVault API Documentation

## Base URL
```
http://localhost:3000/api
```

## Authentication
Most endpoints require authentication using JWT tokens. Include the token in the Authorization header:
```
Authorization: Bearer <your_jwt_token>
```

---

## Authentication Endpoints

### 1. Register User
Create a new user account.

**Endpoint:** `POST /auth/register`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "full_name": "John Doe",
  "phone_number": "+911234567890"
}
```

**Response (201 Created):**
```json
{
  "message": "Registration successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "user_id": 1,
    "email": "user@example.com",
    "full_name": "John Doe",
    "role": "user"
  }
}
```

**Error Response (400 Bad Request):**
```json
{
  "error": "Email already registered."
}
```

---

### 2. Login User
Authenticate an existing user.

**Endpoint:** `POST /auth/login`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "user_id": 1,
    "email": "user@example.com",
    "full_name": "John Doe",
    "role": "user"
  }
}
```

**Error Response (401 Unauthorized):**
```json
{
  "error": "Invalid email or password."
}
```

---

### 3. Get User Profile
Retrieve the authenticated user's profile.

**Endpoint:** `GET /auth/profile`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "user": {
    "user_id": 1,
    "email": "user@example.com",
    "full_name": "John Doe",
    "phone_number": "+911234567890",
    "kyc_status": "verified",
    "account_type": "individual",
    "registration_date": "2024-01-01T00:00:00.000Z",
    "last_login": "2024-01-15T10:30:00.000Z",
    "role": "user"
  }
}
```

---

## Portfolio Endpoints

### 4. Get User Portfolio
Retrieve all holdings in the user's portfolio.

**Endpoint:** `GET /portfolio`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "portfolio": [
    {
      "portfolio_id": 1,
      "stock_symbol": "RELIANCE",
      "quantity": 10,
      "average_buy_price": 2400.00,
      "current_price": 2450.50,
      "total_investment": 24000.00,
      "current_value": 24505.00,
      "profit_loss": 505.00,
      "profit_loss_percentage": 2.10,
      "last_updated": "2024-01-15T10:00:00.000Z"
    }
  ]
}
```

---

### 5. Get Portfolio Summary
Get aggregated portfolio statistics.

**Endpoint:** `GET /portfolio/summary`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "summary": {
    "total_investment": 50000.00,
    "current_value": 52500.00,
    "total_profit_loss": 2500.00,
    "profit_loss_percentage": 5.00,
    "holdings_count": 5,
    "last_updated": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## Order Endpoints

### 6. Place Order
Place a buy or sell order.

**Endpoint:** `POST /orders`

**Headers:**
```
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "stock_symbol": "RELIANCE",
  "order_type": "buy",
  "quantity": 10,
  "price": 2450.50,
  "order_method": "market"
}
```

**Response (201 Created):**
```json
{
  "message": "Order placed successfully",
  "order": {
    "order_id": 123,
    "stock_symbol": "RELIANCE",
    "order_type": "buy",
    "order_status": "pending",
    "quantity": 10,
    "price": 2450.50,
    "total_amount": 24505.00,
    "order_date": "2024-01-15T10:30:00.000Z"
  }
}
```

---

### 7. Get User Orders
Retrieve all orders for the authenticated user.

**Endpoint:** `GET /orders`

**Headers:**
```
Authorization: Bearer <token>
```

**Query Parameters:**
- `status` (optional): Filter by order status (pending, executed, cancelled)
- `from_date` (optional): Start date for filtering
- `to_date` (optional): End date for filtering

**Response (200 OK):**
```json
{
  "orders": [
    {
      "order_id": 123,
      "stock_symbol": "RELIANCE",
      "order_type": "buy",
      "order_status": "executed",
      "quantity": 10,
      "price": 2450.50,
      "total_amount": 24505.00,
      "order_date": "2024-01-15T10:30:00.000Z",
      "execution_date": "2024-01-15T10:31:00.000Z"
    }
  ]
}
```

---

### 8. Get Order by ID
Get details of a specific order.

**Endpoint:** `GET /orders/:id`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "order": {
    "order_id": 123,
    "stock_symbol": "RELIANCE",
    "order_type": "buy",
    "order_status": "executed",
    "quantity": 10,
    "price": 2450.50,
    "total_amount": 24505.00,
    "order_date": "2024-01-15T10:30:00.000Z",
    "execution_date": "2024-01-15T10:31:00.000Z"
  }
}
```

---

### 9. Cancel Order
Cancel a pending order.

**Endpoint:** `DELETE /orders/:id`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "message": "Order cancelled successfully"
}
```

---

## Stock Endpoints

### 10. Get All Stocks
Retrieve all available stocks.

**Endpoint:** `GET /stocks`

**Query Parameters:**
- `page` (optional): Page number for pagination (default: 1)
- `limit` (optional): Items per page (default: 20)
- `sector` (optional): Filter by sector

**Response (200 OK):**
```json
{
  "stocks": [
    {
      "stock_id": 1,
      "stock_symbol": "RELIANCE",
      "company_name": "Reliance Industries Ltd",
      "exchange": "NSE",
      "sector": "Energy",
      "current_price": 2450.50,
      "previous_close": 2440.00,
      "day_high": 2460.00,
      "day_low": 2430.00,
      "volume": 5000000,
      "last_updated": "2024-01-15T10:00:00.000Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100
  }
}
```

---

### 11. Search Stocks
Search for stocks by name or symbol.

**Endpoint:** `GET /stocks/search`

**Query Parameters:**
- `q`: Search query (required)

**Response (200 OK):**
```json
{
  "results": [
    {
      "stock_symbol": "RELIANCE",
      "company_name": "Reliance Industries Ltd",
      "exchange": "NSE",
      "current_price": 2450.50
    }
  ]
}
```

---

### 12. Get Stock Details
Get detailed information about a specific stock.

**Endpoint:** `GET /stocks/:symbol`

**Response (200 OK):**
```json
{
  "stock": {
    "stock_id": 1,
    "stock_symbol": "RELIANCE",
    "company_name": "Reliance Industries Ltd",
    "exchange": "NSE",
    "sector": "Energy",
    "market_cap": 1500000000000,
    "current_price": 2450.50,
    "previous_close": 2440.00,
    "day_high": 2460.00,
    "day_low": 2430.00,
    "week_52_high": 2850.00,
    "week_52_low": 2150.00,
    "volume": 5000000,
    "pe_ratio": 28.5,
    "dividend_yield": 0.35,
    "last_updated": "2024-01-15T10:00:00.000Z"
  }
}
```

---

## Transaction Endpoints

### 13. Get User Transactions
Retrieve transaction history.

**Endpoint:** `GET /transactions`

**Headers:**
```
Authorization: Bearer <token>
```

**Query Parameters:**
- `type` (optional): Filter by transaction type (buy, sell, dividend)
- `from_date` (optional): Start date
- `to_date` (optional): End date

**Response (200 OK):**
```json
{
  "transactions": [
    {
      "transaction_id": 456,
      "stock_symbol": "RELIANCE",
      "transaction_type": "buy",
      "quantity": 10,
      "price_per_unit": 2450.50,
      "total_amount": 24505.00,
      "brokerage_fee": 50.00,
      "tax_amount": 44.11,
      "transaction_date": "2024-01-15T10:31:00.000Z",
      "payment_status": "completed"
    }
  ]
}
```

---

### 14. Get Transaction by ID
Get details of a specific transaction.

**Endpoint:** `GET /transactions/:id`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "transaction": {
    "transaction_id": 456,
    "order_id": 123,
    "stock_symbol": "RELIANCE",
    "transaction_type": "buy",
    "quantity": 10,
    "price_per_unit": 2450.50,
    "total_amount": 24505.00,
    "brokerage_fee": 50.00,
    "tax_amount": 44.11,
    "transaction_date": "2024-01-15T10:31:00.000Z",
    "payment_status": "completed",
    "reference_number": "TXN123456789"
  }
}
```

---

## Watchlist Endpoints

### 15. Get User Watchlist
Retrieve the user's watchlist.

**Endpoint:** `GET /watchlist`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "watchlist": [
    {
      "watchlist_id": 1,
      "stock_symbol": "TCS",
      "added_date": "2024-01-10T00:00:00.000Z",
      "alert_price": 3500.00,
      "alert_type": "above",
      "is_favorite": true,
      "current_price": 3350.75
    }
  ]
}
```

---

### 16. Add to Watchlist
Add a stock to the watchlist.

**Endpoint:** `POST /watchlist`

**Headers:**
```
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "stock_symbol": "TCS",
  "alert_price": 3500.00,
  "alert_type": "above",
  "is_favorite": true
}
```

**Response (201 Created):**
```json
{
  "message": "Stock added to watchlist",
  "watchlist_id": 1
}
```

---

### 17. Remove from Watchlist
Remove a stock from the watchlist.

**Endpoint:** `DELETE /watchlist/:id`

**Headers:**
```
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "message": "Stock removed from watchlist"
}
```

---

## Market Data Endpoints

### 18. Get Market Indices
Get current values of major market indices.

**Endpoint:** `GET /market-data/indices`

**Response (200 OK):**
```json
{
  "indices": [
    {
      "name": "NIFTY 50",
      "value": 19850.45,
      "change": 125.30,
      "change_percentage": 0.63
    },
    {
      "name": "SENSEX",
      "value": 66598.91,
      "change": 412.15,
      "change_percentage": 0.62
    }
  ]
}
```

---

### 19. Get Historical Data
Get historical price data for a stock.

**Endpoint:** `GET /market-data/historical/:symbol`

**Query Parameters:**
- `period` (optional): Time period (1d, 5d, 1m, 3m, 6m, 1y, 5y)

**Response (200 OK):**
```json
{
  "historical_data": [
    {
      "date": "2024-01-15",
      "open_price": 2440.00,
      "high_price": 2460.00,
      "low_price": 2430.00,
      "close_price": 2450.50,
      "volume": 5000000
    }
  ]
}
```

---

## Admin Endpoints

### 20. Get Admin Dashboard
Get system-wide statistics (admin only).

**Endpoint:** `GET /admin/dashboard`

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response (200 OK):**
```json
{
  "stats": {
    "total_users": 10000,
    "active_users": 8500,
    "total_transactions": 150000,
    "total_volume": 5000000000,
    "pending_kyc": 250
  }
}
```

---

### 21. Get All Users (Admin)
Get list of all users (admin only).

**Endpoint:** `GET /admin/users`

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response (200 OK):**
```json
{
  "users": [
    {
      "user_id": 1,
      "email": "user@example.com",
      "full_name": "John Doe",
      "kyc_status": "verified",
      "registration_date": "2024-01-01T00:00:00.000Z",
      "is_active": true
    }
  ]
}
```

---

## Error Codes

- `400 Bad Request` - Invalid input data
- `401 Unauthorized` - Missing or invalid authentication token
- `403 Forbidden` - Insufficient permissions
- `404 Not Found` - Resource not found
- `429 Too Many Requests` - Rate limit exceeded
- `500 Internal Server Error` - Server error

## Rate Limiting

- **Window:** 15 minutes
- **Max Requests:** 100 requests per IP address
- **Header:** `X-RateLimit-Remaining` shows remaining requests

## Pagination

Endpoints that return lists support pagination:
- `page`: Page number (default: 1)
- `limit`: Items per page (default: 20, max: 100)

## Date Formats

All dates are in ISO 8601 format:
```
2024-01-15T10:30:00.000Z
```

## Currency

All monetary values are in Indian Rupees (INR) unless specified otherwise.
