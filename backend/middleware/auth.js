// Authentication Middleware
const { verifyToken } = require('../utils/jwt');
const { pool } = require('../config/database');

// Verify JWT Token and Authenticate User
const authenticate = async (req, res, next) => {
    try {
        // Get token from header
        const authHeader = req.headers.authorization;
        
        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return res.status(401).json({
                error: 'Access denied. No token provided.'
            });
        }

        const token = authHeader.substring(7);
        
        // Verify token
        const decoded = verifyToken(token);
        
        if (!decoded) {
            return res.status(401).json({
                error: 'Invalid or expired token.'
            });
        }

        // Get user from database
        const [users] = await pool.query(
            'SELECT user_id, email, full_name, role, is_active FROM users WHERE user_id = ?',
            [decoded.userId]
        );

        if (users.length === 0 || !users[0].is_active) {
            return res.status(401).json({
                error: 'User not found or inactive.'
            });
        }

        // Attach user to request
        req.user = users[0];
        next();
    } catch (error) {
        console.error('Authentication error:', error);
        res.status(500).json({
            error: 'Authentication failed.'
        });
    }
};

// Check if user is admin
const isAdmin = (req, res, next) => {
    if (req.user && req.user.role === 'admin') {
        next();
    } else {
        res.status(403).json({
            error: 'Access denied. Admin privileges required.'
        });
    }
};

module.exports = {
    authenticate,
    isAdmin
};
