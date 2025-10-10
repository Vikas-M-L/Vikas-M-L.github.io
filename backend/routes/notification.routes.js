// Notification Routes
const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');

// Get user notifications
router.get('/', authenticate, (req, res) => {
    res.json({ message: 'Notifications endpoint' });
});

// Mark notification as read
router.put('/:id/read', authenticate, (req, res) => {
    res.json({ message: 'Mark notification read endpoint' });
});

module.exports = router;
