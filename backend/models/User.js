const mongoose = require('mongoose');
const validator = require('validator');

const userSchema = new mongoose.Schema(
  {
    email: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
      validate: [validator.isEmail, 'Please provide a valid email'],
    },
    name: {
      type: String,
      required: false,
    },
    photoUrl: {
      type: String,
      required: false,
    },
    pairCode: {
      type: String,
      required: true,
      unique: true,
    },
    pairId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Pair',
      required: false,
    },
    createdAt: {
      type: Date,
      default: Date.now,
    },
  },
  { timestamps: true }
);

module.exports = mongoose.model('User', userSchema);
