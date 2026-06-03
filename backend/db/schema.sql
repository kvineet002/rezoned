-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  name VARCHAR(255),
  photo_url TEXT,
  pair_code VARCHAR(10),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Create pairs table
CREATE TABLE IF NOT EXISTS pairs (
  pair_code VARCHAR(10) PRIMARY KEY,
  user1_email VARCHAR(255) NOT NULL,
  user2_email VARCHAR(255),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  CONSTRAINT fk_user1 FOREIGN KEY (user1_email) REFERENCES users(email) ON DELETE CASCADE,
  CONSTRAINT fk_user2 FOREIGN KEY (user2_email) REFERENCES users(email) ON DELETE CASCADE
);

-- Create locations table
CREATE TABLE IF NOT EXISTS locations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  latitude FLOAT NOT NULL,
  longitude FLOAT NOT NULL,
  accuracy FLOAT,
  speed FLOAT,
  timestamp TIMESTAMP DEFAULT NOW(),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_user_timestamp (user_id, timestamp)
);

-- Add index for pair lookups
CREATE INDEX IF NOT EXISTS idx_pairs_user1 ON pairs(user1_email);
CREATE INDEX IF NOT EXISTS idx_pairs_user2 ON pairs(user2_email);

-- Add index for location lookups
CREATE INDEX IF NOT EXISTS idx_locations_user_timestamp ON locations(user_id, timestamp DESC);
