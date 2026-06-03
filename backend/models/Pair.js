const mongoose = require('mongoose');

const pairSchema = new mongoose.Schema(
  {
    pairCode: {
      type: String,
      required: true,
      unique: true,
    },
    user1Email: {
      type: String,
      required: true,
    },
    user2Email: {
      type: String,
      required: false,
    },
    user1Id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: false,
    },
    user2Id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: false,
    },
    isActive: {
      type: Boolean,
      default: false,
    },
    createdAt: {
      type: Date,
      default: Date.now,
    },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Pair', pairSchema);
