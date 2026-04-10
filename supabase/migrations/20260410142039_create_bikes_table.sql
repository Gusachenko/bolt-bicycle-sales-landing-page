/*
  # Create Bikes Table

  ## Overview
  Creates the main product table for the CycleRide bicycle store landing page.

  ## New Tables

  ### bikes
  Stores all bicycle product listings with pricing, categories, images, ratings, and stock status.

  - `id` (uuid, PK) — Unique identifier
  - `name` (text) — Bike model name
  - `category` (text) — One of: Mountain, Road, Electric, Urban, Kids
  - `price` (integer) — Current selling price in USD cents (stored as whole dollars here for simplicity)
  - `original_price` (integer, nullable) — Original price before discount
  - `image_url` (text) — URL to product image (Pexels)
  - `description` (text) — Short product description
  - `rating` (numeric) — Average customer rating (0.0–5.0)
  - `review_count` (integer) — Total number of reviews
  - `badge` (text, nullable) — Optional badge label (New, Sale, Popular, etc.)
  - `in_stock` (boolean) — Whether the bike is available to purchase
  - `created_at` (timestamptz) — Record creation timestamp

  ## Security
  - RLS enabled on `bikes` table
  - Public SELECT policy so visitors can browse the catalog anonymously
  - No INSERT/UPDATE/DELETE for anonymous users (admin-only writes)
*/

CREATE TABLE IF NOT EXISTS bikes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  category text NOT NULL CHECK (category IN ('Mountain', 'Road', 'Electric', 'Urban', 'Kids')),
  price integer NOT NULL,
  original_price integer,
  image_url text NOT NULL,
  description text NOT NULL DEFAULT '',
  rating numeric(2,1) NOT NULL DEFAULT 4.5,
  review_count integer NOT NULL DEFAULT 0,
  badge text,
  in_stock boolean NOT NULL DEFAULT true,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE bikes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view bikes"
  ON bikes FOR SELECT
  TO anon, authenticated
  USING (true);

INSERT INTO bikes (name, category, price, original_price, image_url, description, rating, review_count, badge, in_stock) VALUES
  ('TrailBlazer X9 Pro', 'Mountain', 1499, 1799, 'https://images.pexels.com/photos/100582/pexels-photo-100582.jpeg?auto=compress&cs=tinysrgb&w=600', 'Full-suspension trail bike with 29" wheels and 140mm travel. Dominates any terrain.', 4.9, 284, 'Popular', true),
  ('Apex Road SL', 'Road', 2199, NULL, 'https://images.pexels.com/photos/1208777/pexels-photo-1208777.jpeg?auto=compress&cs=tinysrgb&w=600', 'Lightweight carbon road bike designed for speed. Shimano 105 groupset standard.', 4.8, 156, 'New', true),
  ('VoltRider E7 Urban', 'Electric', 2899, 3299, 'https://images.pexels.com/photos/8294603/pexels-photo-8294603.jpeg?auto=compress&cs=tinysrgb&w=600', '500W mid-drive motor with 80km range. Smart LCD display and hydraulic disc brakes.', 4.9, 412, 'Sale', true),
  ('City Glide 3', 'Urban', 749, NULL, 'https://images.pexels.com/photos/3608311/pexels-photo-3608311.jpeg?auto=compress&cs=tinysrgb&w=600', 'Comfortable upright geometry with integrated lights and rear rack. Perfect for daily commutes.', 4.6, 98, NULL, true),
  ('Summit HT 27.5', 'Mountain', 899, 1099, 'https://images.pexels.com/photos/1149601/pexels-photo-1149601.jpeg?auto=compress&cs=tinysrgb&w=600', 'Hardtail mountain bike with 100mm fork and 1x drivetrain. Agile and responsive.', 4.7, 203, 'Sale', true),
  ('Aerostrike Carbon', 'Road', 3499, NULL, 'https://images.pexels.com/photos/248547/pexels-photo-248547.jpeg?auto=compress&cs=tinysrgb&w=600', 'Race-ready full carbon frame. Shimano Ultegra Di2 electronic shifting included.', 5.0, 67, 'New', true),
  ('E-Trail Explorer', 'Electric', 3199, NULL, 'https://images.pexels.com/photos/276517/pexels-photo-276517.jpeg?auto=compress&cs=tinysrgb&w=600', 'Electric mountain bike with 250W motor and full-suspension for all-day adventures.', 4.8, 89, 'New', true),
  ('Metro Cruiser 7', 'Urban', 589, 699, 'https://images.pexels.com/photos/2158963/pexels-photo-2158963.jpeg?auto=compress&cs=tinysrgb&w=600', '7-speed drivetrain with fenders and kickstand included. The ultimate city companion.', 4.5, 174, 'Sale', true),
  ('Junior Rocket 20"', 'Kids', 299, NULL, 'https://images.pexels.com/photos/1149601/pexels-photo-1149601.jpeg?auto=compress&cs=tinysrgb&w=600', 'Lightweight aluminum frame with hand brakes and adjustable saddle for ages 6–10.', 4.8, 321, 'Popular', true),
  ('Enduro Beast 29', 'Mountain', 2799, NULL, 'https://images.pexels.com/photos/100582/pexels-photo-100582.jpeg?auto=compress&cs=tinysrgb&w=600', '160mm travel enduro beast with SRAM GX Eagle and Fox suspension. Built to go fast and hard.', 4.9, 142, NULL, false),
  ('SprintLine 105', 'Road', 1299, 1499, 'https://images.pexels.com/photos/1208777/pexels-photo-1208777.jpeg?auto=compress&cs=tinysrgb&w=600', 'Aluminum endurance road bike with relaxed geometry. Great entry into road cycling.', 4.6, 228, 'Sale', true),
  ('EcoRide Folding E', 'Electric', 1799, NULL, 'https://images.pexels.com/photos/8294603/pexels-photo-8294603.jpeg?auto=compress&cs=tinysrgb&w=600', 'Foldable electric commuter with 350W motor. Fits in any apartment, office or car trunk.', 4.7, 305, NULL, true);
