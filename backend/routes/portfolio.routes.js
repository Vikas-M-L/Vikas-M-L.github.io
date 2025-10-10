// Portfolio Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Get user portfolio
router.get('/', authenticate, (req, res) => {
    res.json({ message: 'Portfolio endpoint' });
});

// Get portfolio summary
router.get('/summary', authenticate, (req, res) => {
    res.json({ message: 'Portfolio summary endpoint' });
});

module.exports = router;
