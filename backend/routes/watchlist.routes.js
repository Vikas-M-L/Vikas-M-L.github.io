// Watchlist Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Get user watchlist
router.get('/', authenticate, (req, res) => {
    res.json({ message: 'Watchlist endpoint' });
});

// Add to watchlist
router.post('/', authenticate, (req, res) => {
    res.json({ message: 'Add to watchlist endpoint' });
});

module.exports = router;
