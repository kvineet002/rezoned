const express = require('express');
const jwt = require('jsonwebtoken');
const User = require('../models/User');
const Pair = require('../models/Pair');
const authMiddleware = require('../middleware/auth');

const router = express.Router();

// Generate random 5-digit pair code
const generatePairCode = () => {
  return Math.floor(10000 + Math.random() * 90000).toString();
};

// POST /auth/create-pair
// Input: { email }
// Output: { pairCode, user }
router.post('/create-pair', async (req, res) => {
  try {
    const { email } = req.body;
    console.log('Create pair request:', { email });
    if (!email) {
      return res.status(400).json({ error: 'Email is required' });
    }

    // Check if user already exists
    let user = await User.findOne({ email });
    if (user) {
      return res.status(400).json({ error: 'User already exists' });
    }

    // Generate unique pair code
    let pairCode = generatePairCode();
    while (await Pair.findOne({ pairCode })) {
      pairCode = generatePairCode();
    }

    // Create pair
    const pair = await Pair.create({
      pairCode,
      user1Email: email,
      isActive: false,
    });

    // Create user
    user = await User.create({
      email,
      pairCode,
      pairId: pair._id,
    });

    res.status(201).json({
      pairCode,
      user,
    });
  } catch (error) {
    console.error('Create pair error:', error);
    res.status(500).json({ error: error.message });
  }
});

// POST /auth/join-pair
// Input: { pairCode, email, name, photoUrl }
// Output: { token, user, pair }
router.post('/join-pair', async (req, res) => {
  try {
    const { pairCode, email, name, photoUrl } = req.body;

    if (!pairCode || !email) {
      return res.status(400).json({ error: 'Pair code and email are required' });
    }

    // Find pair
    const pair = await Pair.findOne({ pairCode });
    if (!pair) {
      return res.status(404).json({ error: 'Pair code not found' });
    }

    if (pair.user2Email) {
      return res.status(400).json({ error: 'Pair is already complete' });
    }

    // Check if email different from user1
    if (pair.user1Email === email) {
      return res.status(400).json({ error: 'User already in this pair' });
    }

    // Check if user2 already exists
    let user2 = await User.findOne({ email });
    if (user2) {
      return res.status(400).json({ error: 'Email already in use' });
    }

    // Create user2
    user2 = await User.create({
      email,
      name,
      photoUrl,
      pairCode,
      pairId: pair._id,
    });

    // Update pair
    pair.user2Email = email;
    pair.user2Id = user2._id;
    pair.isActive = true;
    await pair.save();

    // Generate JWT token
    const token = jwt.sign(
      { userId: user2._id, email: user2.email, pairCode },
      process.env.JWT_SECRET,
      { expiresIn: '30d' }
    );

    res.status(201).json({
      token,
      user: user2,
      pair,
    });
  } catch (error) {
    console.error('Join pair error:', error);
    res.status(500).json({ error: error.message });
  }
});

// POST /auth/login
// Input: { email }
// Output: { token, user, pair }
router.post('/login', async (req, res) => {
  try {
    const { email } = req.body;

    if (!email) {
      return res.status(400).json({ error: 'Email is required' });
    }

    const user = await User.findOne({ email }).populate('pairId');
    if (!user) {
      return res.status(404).json({ error: 'User not found' });
    }

    // Generate JWT token
    const token = jwt.sign(
      { userId: user._id, email: user.email, pairCode: user.pairCode },
      process.env.JWT_SECRET,
      { expiresIn: '30d' }
    );

    res.json({
      token,
      user,
      pair: user.pairId,
    });
  } catch (error) {
    console.error('Login error:', error);
    res.status(500).json({ error: error.message });
  }
});

// GET /auth/me (protected)
// Output: { user, pair }
router.get('/me', authMiddleware, async (req, res) => {
  try {
    const user = await User.findById(req.user.userId).populate('pairId');
    if (!user) {
      return res.status(404).json({ error: 'User not found' });
    }

    res.json({
      user,
      pair: user.pairId,
    });
  } catch (error) {
    console.error('Get user error:', error);
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;
