// User Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Get user profile
router.get('/profile', authenticate, (req, res) => {
    res.json({ message: 'User profile endpoint' });
});

// Update user profile
router.put('/profile', authenticate, (req, res) => {
    res.json({ message: 'Update profile endpoint' });
});

module.exports = router;
