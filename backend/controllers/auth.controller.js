// Authentication Controller
const bcrypt = require('bcryptjs');
const { pool } = require('../config/database');
const { generateToken } = require('../utils/jwt');
const { body, validationResult } = require('express-validator');

// Register new user
const register = async (req, res) => {
    try {
        // Validate input
        const errors = validationResult(req);
        if (!errors.isEmpty()) {
            return res.status(400).json({ errors: errors.array() });
        }

        const { email, password, full_name, phone_number } = req.body;

        // Check if user already exists
        const [existingUsers] = await pool.query(
            'SELECT user_id FROM users WHERE email = ?',
            [email]
        );

        if (existingUsers.length > 0) {
            return res.status(400).json({
                error: 'Email already registered.'
            });
        }

        // Hash password
        const password_hash = await bcrypt.hash(password, 10);

        // Insert new user
        const [result] = await pool.query(
            'INSERT INTO users (email, password_hash, full_name, phone_number) VALUES (?, ?, ?, ?)',
            [email, password_hash, full_name, phone_number]
        );

        // Generate token
        const token = generateToken({
            userId: result.insertId,
            email: email,
            role: 'user'
        });

        res.status(201).json({
            message: 'Registration successful',
            token,
            user: {
                user_id: result.insertId,
                email,
                full_name,
                role: 'user'
            }
        });
    } catch (error) {
        console.error('Registration error:', error);
        res.status(500).json({
            error: 'Registration failed. Please try again.'
        });
    }
};

// Login user
const login = async (req, res) => {
    try {
        const { email, password } = req.body;

        // Get user from database
        const [users] = await pool.query(
            'SELECT user_id, email, password_hash, full_name, role, is_active FROM users WHERE email = ?',
            [email]
        );

        if (users.length === 0) {
            return res.status(401).json({
                error: 'Invalid email or password.'
            });
        }

        const user = users[0];

        // Check if user is active
        if (!user.is_active) {
            return res.status(403).json({
                error: 'Account is inactive. Please contact support.'
            });
        }

        // Verify password
        const isPasswordValid = await bcrypt.compare(password, user.password_hash);

        if (!isPasswordValid) {
            return res.status(401).json({
                error: 'Invalid email or password.'
            });
        }

        // Update last login
        await pool.query(
            'UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = ?',
            [user.user_id]
        );

        // Generate token
        const token = generateToken({
            userId: user.user_id,
            email: user.email,
            role: user.role
        });

        res.json({
            message: 'Login successful',
            token,
            user: {
                user_id: user.user_id,
                email: user.email,
                full_name: user.full_name,
                role: user.role
            }
        });
    } catch (error) {
        console.error('Login error:', error);
        res.status(500).json({
            error: 'Login failed. Please try again.'
        });
    }
};

// Get current user profile
const getProfile = async (req, res) => {
    try {
        const [users] = await pool.query(
            `SELECT user_id, email, full_name, phone_number, kyc_status, 
             account_type, registration_date, last_login, role 
             FROM users WHERE user_id = ?`,
            [req.user.user_id]
        );

        if (users.length === 0) {
            return res.status(404).json({
                error: 'User not found.'
            });
        }

        res.json({ user: users[0] });
    } catch (error) {
        console.error('Profile fetch error:', error);
        res.status(500).json({
            error: 'Failed to fetch profile.'
        });
    }
};

module.exports = {
    register,
    login,
    getProfile
};
