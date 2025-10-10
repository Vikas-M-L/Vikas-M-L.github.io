// Transaction Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Get user transactions
router.get('/', authenticate, (req, res) => {
    res.json({ message: 'Transactions endpoint' });
});

// Get transaction by ID
router.get('/:id', authenticate, (req, res) => {
    res.json({ message: 'Transaction detail endpoint' });
});

module.exports = router;
