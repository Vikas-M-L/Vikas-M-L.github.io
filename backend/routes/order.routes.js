// Order Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Place new order
router.post('/', authenticate, (req, res) => {
    res.json({ message: 'Place order endpoint' });
});

// Get user orders
router.get('/', authenticate, (req, res) => {
    res.json({ message: 'Get orders endpoint' });
});

module.exports = router;
