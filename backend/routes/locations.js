const express = require('express');
const Location = require('../models/Location');
const User = require('../models/User');
const Pair = require('../models/Pair');
const authMiddleware = require('../middleware/auth');

const router = express.Router();

// POST /locations/update (protected)
// Input: { latitude, longitude, accuracy, speed }
// Output: { location }
router.post('/update', authMiddleware, async (req, res) => {
  try {
    const { latitude, longitude, accuracy, speed } = req.body;
    const userId = req.user.userId;

    if (latitude === undefined || longitude === undefined) {
      return res.status(400).json({ error: 'Latitude and longitude are required' });
    }

    const location = await Location.create({
      userId,
      latitude,
      longitude,
      accuracy,
      speed,
      timestamp: new Date(),
    });

    res.status(201).json({
      location,
    });
  } catch (error) {
    console.error('Update location error:', error);
    res.status(500).json({ error: error.message });
  }
});

// GET /locations/latest (protected)
// Output: { myLocation, partnerLocation }
router.get('/latest', authMiddleware, async (req, res) => {
  try {
    const userId = req.user.userId;

    // Get current user and their pair
    const user = await User.findById(userId).populate('pairId');
    if (!user || !user.pairId) {
      return res.status(404).json({ error: 'User pair not found' });
    }

    const pair = user.pairId;
    const partnerId = pair.user1Id?.toString() === userId ? pair.user2Id : pair.user1Id;

    if (!partnerId) {
      return res.status(404).json({ error: 'Partner not found in pair' });
    }

    // Get latest location for current user
    const myLocation = await Location.findOne({ userId }).sort({ timestamp: -1 });

    // Get latest location for partner
    const partnerLocation = await Location.findOne({ userId: partnerId }).sort({ timestamp: -1 });

    res.json({
      myLocation,
      partnerLocation,
    });
  } catch (error) {
    console.error('Get latest location error:', error);
    res.status(500).json({ error: error.message });
  }
});

// GET /locations/timeline (protected)
// Query: userId (optional, defaults to current user), date (YYYY-MM-DD)
// Output: { events: [{ type, coordinates, timestamp, place }] }
router.get('/timeline', authMiddleware, async (req, res) => {
  try {
    const userId = req.user.userId;
    let { date } = req.query;

    if (!date) {
      const today = new Date();
      date = today.toISOString().split('T')[0];
    }

    // Parse date
    const startDate = new Date(`${date}T00:00:00Z`);
    const endDate = new Date(`${date}T23:59:59Z`);

    // Get all locations for the day
    const locations = await Location.find({
      userId,
      timestamp: { $gte: startDate, $lte: endDate },
    }).sort({ timestamp: 1 });

    res.json({
      date,
      locations,
    });
  } catch (error) {
    console.error('Get timeline error:', error);
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;
