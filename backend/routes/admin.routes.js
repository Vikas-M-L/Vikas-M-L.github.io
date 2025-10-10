// Admin Routes
const express = require('express');
const router = express.Router();
const { authenticate, isAdmin } = require('../middleware/auth');

// Get dashboard stats
router.get('/dashboard', authenticate, isAdmin, (req, res) => {
    res.json({ message: 'Admin dashboard endpoint' });
});

// Get all users
router.get('/users', authenticate, isAdmin, (req, res) => {
    res.json({ message: 'Admin users endpoint' });
});

module.exports = router;
