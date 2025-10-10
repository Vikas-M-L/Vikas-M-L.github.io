// Stock Routes
const express = require('express');
const router = express.Router();

// Get all stocks
router.get('/', (req, res) => {
    res.json({ message: 'Stocks list endpoint' });
});

// Search stocks
router.get('/search', (req, res) => {
    res.json({ message: 'Stock search endpoint' });
});

// Get stock details
router.get('/:symbol', (req, res) => {
    res.json({ message: 'Stock detail endpoint' });
});

module.exports = router;
