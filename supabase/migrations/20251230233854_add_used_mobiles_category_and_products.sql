/*
  # Add Used Mobiles Category and Products

  ## Changes

  1. New Category
    - Add "Used Mobiles" category with description and image

  2. New Products
    - Add 15+ refurbished mobile phone products
    - Include various brands: Xiaomi, OnePlus, Samsung, Apple
    - Each product includes:
      - Name, description, specifications (RAM, storage, processor, display)
      - Pricing with discounts
      - Stock quantities
      - Warranty information
      - Multiple product images
      - Condition ratings

  ## Product Details
  - All products are refurbished/used mobiles
  - Competitive pricing based on Cashify.in data
  - Include popular models from budget to premium segment
  - 6-month warranty included for all devices
*/

-- Insert Used Mobiles category
INSERT INTO categories (name, slug, description, image_url) VALUES
  ('Used Mobiles', 'used-mobiles', 'Certified refurbished smartphones with warranty', 'https://images.pexels.com/photos/887751/pexels-photo-887751.jpeg?auto=compress&cs=tinysrgb&w=800')
ON CONFLICT (slug) DO NOTHING;

-- Insert mobile products
INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Redmi Note 11 Pro Plus 5G',
  'xiaomi-redmi-note-11-pro-plus-5g',
  '32-point quality checked refurbished smartphone with 6-month warranty. Features 120Hz AMOLED display, 67W fast charging, and 108MP camera.',
  '{"processor": "MediaTek Dimensity 920", "ram": "8GB", "storage": "128GB", "display": "6.67 inch AMOLED", "camera": "108MP + 8MP + 2MP", "battery": "4500mAh", "os": "Android 12"}'::jsonb,
  10299,
  24299,
  15,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/887751/pexels-photo-887751.jpeg?auto=compress&cs=tinysrgb&w=800", "https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'OnePlus Nord CE 2 Lite 5G',
  'oneplus-nord-ce-2-lite-5g',
  'Premium refurbished OnePlus device with 5G capability. Smooth 120Hz display and powerful Snapdragon processor.',
  '{"processor": "Snapdragon 695 5G", "ram": "6GB", "storage": "128GB", "display": "6.59 inch LCD 120Hz", "camera": "64MP + 2MP + 2MP", "battery": "5000mAh", "os": "OxygenOS 12"}'::jsonb,
  9599,
  23399,
  12,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Redmi Note 9 Pro Max',
  'xiaomi-redmi-note-9-pro-max',
  'High-performance refurbished device with 64MP quad camera and massive 5020mAh battery.',
  '{"processor": "Snapdragon 720G", "ram": "6GB", "storage": "64GB", "display": "6.67 inch LCD", "camera": "64MP + 8MP + 5MP + 2MP", "battery": "5020mAh", "os": "Android 10"}'::jsonb,
  6899,
  14299,
  20,
  'Good',
  6,
  '["https://images.pexels.com/photos/1092644/pexels-photo-1092644.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Redmi Note 9',
  'xiaomi-redmi-note-9',
  'Budget-friendly refurbished smartphone with quad camera setup and long-lasting battery.',
  '{"processor": "MediaTek Helio G85", "ram": "4GB", "storage": "64GB", "display": "6.53 inch LCD", "camera": "48MP + 8MP + 2MP + 2MP", "battery": "5020mAh", "os": "Android 10"}'::jsonb,
  6099,
  11099,
  25,
  'Good',
  6,
  '["https://images.pexels.com/photos/699122/pexels-photo-699122.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Redmi 9 Power',
  'xiaomi-redmi-9-power',
  'Power-packed refurbished device with 6000mAh battery for extended usage.',
  '{"processor": "Snapdragon 662", "ram": "4GB", "storage": "64GB", "display": "6.53 inch LCD", "camera": "48MP + 8MP + 2MP + 2MP", "battery": "6000mAh", "os": "Android 10"}'::jsonb,
  5799,
  10699,
  18,
  'Good',
  6,
  '["https://images.pexels.com/photos/1092671/pexels-photo-1092671.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Redmi 9i',
  'xiaomi-redmi-9i',
  'Entry-level refurbished smartphone perfect for basic usage and reliable performance.',
  '{"processor": "MediaTek Helio G25", "ram": "4GB", "storage": "64GB", "display": "6.53 inch LCD", "camera": "13MP", "battery": "5000mAh", "os": "Android 10"}'::jsonb,
  5199,
  9599,
  30,
  'Good',
  6,
  '["https://images.pexels.com/photos/163065/mobile-phone-android-apps-163065.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Samsung Galaxy M32',
  'samsung-galaxy-m32',
  'Refurbished Samsung with stunning AMOLED display and 64MP camera for vibrant photography.',
  '{"processor": "MediaTek Helio G80", "ram": "6GB", "storage": "128GB", "display": "6.4 inch Super AMOLED", "camera": "64MP + 8MP + 2MP + 2MP", "battery": "6000mAh", "os": "Android 11"}'::jsonb,
  8999,
  16999,
  15,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/1092644/pexels-photo-1092644.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Samsung Galaxy A52s 5G',
  'samsung-galaxy-a52s-5g',
  'Premium refurbished Samsung with 5G, 120Hz display, and flagship-level camera performance.',
  '{"processor": "Snapdragon 778G 5G", "ram": "8GB", "storage": "128GB", "display": "6.5 inch Super AMOLED 120Hz", "camera": "64MP + 12MP + 5MP + 5MP", "battery": "4500mAh", "os": "Android 11"}'::jsonb,
  14999,
  29999,
  10,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Apple iPhone 11',
  'apple-iphone-11-refurbished',
  'Certified refurbished iPhone 11 with A13 Bionic chip, dual cameras, and iOS updates.',
  '{"processor": "A13 Bionic", "ram": "4GB", "storage": "64GB", "display": "6.1 inch Liquid Retina", "camera": "12MP Dual", "battery": "3110mAh", "os": "iOS 17"}'::jsonb,
  27999,
  54900,
  8,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Apple iPhone XR',
  'apple-iphone-xr-refurbished',
  'Popular refurbished iPhone with great battery life, powerful performance, and premium build.',
  '{"processor": "A12 Bionic", "ram": "3GB", "storage": "64GB", "display": "6.1 inch Liquid Retina", "camera": "12MP Single", "battery": "2942mAh", "os": "iOS 17"}'::jsonb,
  19999,
  41900,
  12,
  'Good',
  6,
  '["https://images.pexels.com/photos/887751/pexels-photo-887751.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'OnePlus 9R 5G',
  'oneplus-9r-5g-refurbished',
  'High-performance refurbished OnePlus with Snapdragon 870 and 65W fast charging.',
  '{"processor": "Snapdragon 870", "ram": "8GB", "storage": "128GB", "display": "6.55 inch AMOLED 120Hz", "camera": "48MP + 16MP + 5MP + 2MP", "battery": "4500mAh", "os": "OxygenOS 13"}'::jsonb,
  18999,
  39999,
  7,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Realme 9 Pro Plus 5G',
  'realme-9-pro-plus-5g',
  'Feature-rich refurbished device with 90Hz AMOLED display and 60W fast charging.',
  '{"processor": "MediaTek Dimensity 920", "ram": "6GB", "storage": "128GB", "display": "6.4 inch AMOLED 90Hz", "camera": "50MP + 8MP + 2MP", "battery": "4500mAh", "os": "Android 12"}'::jsonb,
  11999,
  24999,
  14,
  'Good',
  6,
  '["https://images.pexels.com/photos/699122/pexels-photo-699122.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Vivo V23 5G',
  'vivo-v23-5g-refurbished',
  'Stylish refurbished device with 50MP front camera and color-changing design.',
  '{"processor": "MediaTek Dimensity 920", "ram": "8GB", "storage": "128GB", "display": "6.44 inch AMOLED 90Hz", "camera": "64MP + 8MP + 2MP", "battery": "4200mAh", "os": "Android 12"}'::jsonb,
  15999,
  29990,
  10,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/1092671/pexels-photo-1092671.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Samsung Galaxy S20 FE 5G',
  'samsung-galaxy-s20-fe-5g',
  'Premium refurbished Samsung flagship with 120Hz display and triple camera setup.',
  '{"processor": "Snapdragon 865", "ram": "8GB", "storage": "128GB", "display": "6.5 inch Super AMOLED 120Hz", "camera": "12MP + 8MP + 12MP", "battery": "4500mAh", "os": "Android 13"}'::jsonb,
  21999,
  47999,
  6,
  'Excellent',
  6,
  '["https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  true,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;

INSERT INTO products (category_id, name, slug, description, specifications, price, original_price, stock_quantity, condition, warranty_months, images, is_featured, is_active)
SELECT 
  c.id,
  'Xiaomi Mi 11X',
  'xiaomi-mi-11x-refurbished',
  'Powerful refurbished device with Snapdragon 870 and 120Hz AMOLED display.',
  '{"processor": "Snapdragon 870", "ram": "6GB", "storage": "128GB", "display": "6.67 inch AMOLED 120Hz", "camera": "48MP + 8MP + 5MP", "battery": "4520mAh", "os": "Android 11"}'::jsonb,
  13999,
  27999,
  11,
  'Good',
  6,
  '["https://images.pexels.com/photos/163065/mobile-phone-android-apps-163065.jpeg?auto=compress&cs=tinysrgb&w=800"]'::jsonb,
  false,
  true
FROM categories c WHERE c.slug = 'used-mobiles'
ON CONFLICT (slug) DO NOTHING;