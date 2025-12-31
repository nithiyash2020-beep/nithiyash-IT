/*
  # Add Admin Role and Permissions

  ## Changes

  1. Customers Table Update
    - Add `is_admin` (boolean, default false) - Admin flag for users

  2. Security Updates
    - Add admin policies to allow admins to view all orders
    - Add admin policies to allow admins to view all customers
    - Add admin policies to allow admins to view all products (including inactive)
    - Add admin policies to allow admins to manage products
    - Add admin policies to allow admins to update order status

  ## Important Notes
  - Only users with `is_admin = true` in the customers table can access CRM functions
  - Admins can view and manage all data across the platform
  - Regular users maintain their existing restricted access
*/

-- Add is_admin column to customers table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'customers' AND column_name = 'is_admin'
  ) THEN
    ALTER TABLE customers ADD COLUMN is_admin boolean DEFAULT false;
  END IF;
END $$;

-- Create function to check if user is admin
CREATE OR REPLACE FUNCTION is_admin()
RETURNS boolean AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM customers
    WHERE id = auth.uid()
    AND is_admin = true
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Admin policies for products (view all including inactive)
CREATE POLICY "Admins can view all products"
  ON products FOR SELECT
  TO authenticated
  USING (is_admin());

-- Admin policies for products (manage all)
CREATE POLICY "Admins can insert products"
  ON products FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY "Admins can update products"
  ON products FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY "Admins can delete products"
  ON products FOR DELETE
  TO authenticated
  USING (is_admin());

-- Admin policies for orders (view all)
CREATE POLICY "Admins can view all orders"
  ON orders FOR SELECT
  TO authenticated
  USING (is_admin());

-- Admin policies for orders (update status)
CREATE POLICY "Admins can update orders"
  ON orders FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

-- Admin policies for customers (view all)
CREATE POLICY "Admins can view all customers"
  ON customers FOR SELECT
  TO authenticated
  USING (is_admin());

-- Admin policies for order_items (view all)
CREATE POLICY "Admins can view all order items"
  ON order_items FOR SELECT
  TO authenticated
  USING (is_admin());

-- Admin policies for categories (manage)
CREATE POLICY "Admins can insert categories"
  ON categories FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY "Admins can update categories"
  ON categories FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY "Admins can delete categories"
  ON categories FOR DELETE
  TO authenticated
  USING (is_admin());