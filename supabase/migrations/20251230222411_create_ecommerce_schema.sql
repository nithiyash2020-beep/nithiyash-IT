/*
  # E-commerce Platform Schema for Nithiyash

  ## Overview
  Complete e-commerce database schema with CRM capabilities for refurbished electronics store.

  ## New Tables
  
  ### 1. categories
  - `id` (uuid, primary key) - Unique category identifier
  - `name` (text) - Category name (Laptops, Desktops, Servers, etc.)
  - `slug` (text) - URL-friendly slug
  - `description` (text) - Category description
  - `image_url` (text) - Category image
  - `created_at` (timestamptz) - Creation timestamp

  ### 2. products
  - `id` (uuid, primary key) - Unique product identifier
  - `category_id` (uuid) - Foreign key to categories
  - `name` (text) - Product name
  - `slug` (text) - URL-friendly slug
  - `description` (text) - Product description
  - `specifications` (jsonb) - Product specs (processor, RAM, storage, etc.)
  - `price` (decimal) - Product price
  - `original_price` (decimal) - Original price before discount
  - `stock_quantity` (integer) - Available stock
  - `condition` (text) - Refurbished condition (Excellent, Good, Fair)
  - `warranty_months` (integer) - Warranty period in months
  - `images` (jsonb) - Array of image URLs
  - `is_featured` (boolean) - Featured product flag
  - `is_active` (boolean) - Product active status
  - `created_at` (timestamptz) - Creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 3. customers
  - `id` (uuid, primary key) - Links to auth.users
  - `full_name` (text) - Customer full name
  - `email` (text) - Customer email
  - `phone` (text) - Contact number
  - `address` (text) - Shipping address
  - `city` (text) - City
  - `state` (text) - State
  - `pincode` (text) - Postal code
  - `total_orders` (integer) - Total orders count
  - `total_spent` (decimal) - Total amount spent
  - `notes` (text) - CRM notes
  - `created_at` (timestamptz) - Registration date
  - `updated_at` (timestamptz) - Last update

  ### 4. orders
  - `id` (uuid, primary key) - Unique order identifier
  - `order_number` (text) - Human-readable order number
  - `customer_id` (uuid) - Foreign key to customers
  - `status` (text) - Order status (pending, processing, shipped, delivered, cancelled)
  - `subtotal` (decimal) - Subtotal amount
  - `tax` (decimal) - Tax amount
  - `shipping` (decimal) - Shipping cost
  - `total` (decimal) - Total amount
  - `shipping_name` (text) - Shipping recipient name
  - `shipping_phone` (text) - Shipping contact
  - `shipping_address` (text) - Shipping address
  - `shipping_city` (text) - Shipping city
  - `shipping_state` (text) - Shipping state
  - `shipping_pincode` (text) - Shipping pincode
  - `payment_method` (text) - Payment method
  - `payment_status` (text) - Payment status
  - `notes` (text) - Order notes
  - `created_at` (timestamptz) - Order date
  - `updated_at` (timestamptz) - Last update

  ### 5. order_items
  - `id` (uuid, primary key) - Unique item identifier
  - `order_id` (uuid) - Foreign key to orders
  - `product_id` (uuid) - Foreign key to products
  - `product_name` (text) - Product name snapshot
  - `quantity` (integer) - Quantity ordered
  - `unit_price` (decimal) - Price per unit
  - `total_price` (decimal) - Total line item price
  - `created_at` (timestamptz) - Creation timestamp

  ### 6. cart_items
  - `id` (uuid, primary key) - Unique cart item identifier
  - `user_id` (uuid) - Foreign key to auth.users
  - `product_id` (uuid) - Foreign key to products
  - `quantity` (integer) - Quantity in cart
  - `created_at` (timestamptz) - Added to cart date
  - `updated_at` (timestamptz) - Last update

  ## Security
  - Enable RLS on all tables
  - Public read access for categories and products
  - Authenticated users can manage their own cart and view their orders
  - Customers can view and update their own profile
  - Order creation requires authentication
*/

-- Categories table
CREATE TABLE IF NOT EXISTS categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  slug text UNIQUE NOT NULL,
  description text DEFAULT '',
  image_url text DEFAULT '',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Categories are viewable by everyone"
  ON categories FOR SELECT
  TO anon, authenticated
  USING (true);

-- Products table
CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id uuid REFERENCES categories(id) ON DELETE CASCADE,
  name text NOT NULL,
  slug text UNIQUE NOT NULL,
  description text DEFAULT '',
  specifications jsonb DEFAULT '{}',
  price decimal(10,2) NOT NULL,
  original_price decimal(10,2),
  stock_quantity integer DEFAULT 0,
  condition text DEFAULT 'Good',
  warranty_months integer DEFAULT 6,
  images jsonb DEFAULT '[]',
  is_featured boolean DEFAULT false,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Products are viewable by everyone"
  ON products FOR SELECT
  TO anon, authenticated
  USING (is_active = true);

-- Customers table
CREATE TABLE IF NOT EXISTS customers (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name text DEFAULT '',
  email text NOT NULL,
  phone text DEFAULT '',
  address text DEFAULT '',
  city text DEFAULT '',
  state text DEFAULT '',
  pincode text DEFAULT '',
  total_orders integer DEFAULT 0,
  total_spent decimal(10,2) DEFAULT 0,
  notes text DEFAULT '',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE customers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Customers can view own profile"
  ON customers FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Customers can update own profile"
  ON customers FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Customers can insert own profile"
  ON customers FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);

-- Orders table
CREATE TABLE IF NOT EXISTS orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_number text UNIQUE NOT NULL,
  customer_id uuid REFERENCES customers(id) ON DELETE CASCADE,
  status text DEFAULT 'pending',
  subtotal decimal(10,2) DEFAULT 0,
  tax decimal(10,2) DEFAULT 0,
  shipping decimal(10,2) DEFAULT 0,
  total decimal(10,2) DEFAULT 0,
  shipping_name text NOT NULL,
  shipping_phone text NOT NULL,
  shipping_address text NOT NULL,
  shipping_city text NOT NULL,
  shipping_state text NOT NULL,
  shipping_pincode text NOT NULL,
  payment_method text DEFAULT 'cod',
  payment_status text DEFAULT 'pending',
  notes text DEFAULT '',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Customers can view own orders"
  ON orders FOR SELECT
  TO authenticated
  USING (auth.uid() = customer_id);

CREATE POLICY "Customers can create own orders"
  ON orders FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = customer_id);

-- Order items table
CREATE TABLE IF NOT EXISTS order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid REFERENCES orders(id) ON DELETE CASCADE,
  product_id uuid REFERENCES products(id) ON DELETE SET NULL,
  product_name text NOT NULL,
  quantity integer NOT NULL,
  unit_price decimal(10,2) NOT NULL,
  total_price decimal(10,2) NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Customers can view own order items"
  ON order_items FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM orders
      WHERE orders.id = order_items.order_id
      AND orders.customer_id = auth.uid()
    )
  );

CREATE POLICY "Customers can create order items for own orders"
  ON order_items FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM orders
      WHERE orders.id = order_items.order_id
      AND orders.customer_id = auth.uid()
    )
  );

-- Cart items table
CREATE TABLE IF NOT EXISTS cart_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  product_id uuid REFERENCES products(id) ON DELETE CASCADE,
  quantity integer DEFAULT 1,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(user_id, product_id)
);

ALTER TABLE cart_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own cart"
  ON cart_items FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert to own cart"
  ON cart_items FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own cart"
  ON cart_items FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete from own cart"
  ON cart_items FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Insert default categories
INSERT INTO categories (name, slug, description, image_url) VALUES
  ('Laptops', 'laptops', 'Refurbished laptops from top brands', 'https://images.pexels.com/photos/303383/pexels-photo-303383.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Desktops', 'desktops', 'Refurbished desktop computers', 'https://images.pexels.com/photos/1029757/pexels-photo-1029757.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Servers', 'servers', 'Enterprise-grade refurbished servers', 'https://images.pexels.com/photos/325229/pexels-photo-325229.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Antivirus', 'antivirus', 'Antivirus and security software', 'https://images.pexels.com/photos/60504/security-protection-anti-virus-software-60504.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('CCTV', 'cctv', 'Security cameras and surveillance systems', 'https://images.pexels.com/photos/430208/pexels-photo-430208.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Accessories', 'accessories', 'Computer accessories and peripherals', 'https://images.pexels.com/photos/2115257/pexels-photo-2115257.jpeg?auto=compress&cs=tinysrgb&w=800')
ON CONFLICT (slug) DO NOTHING;

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_products_featured ON products(is_featured) WHERE is_featured = true;
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_cart_items_user ON cart_items(user_id);
