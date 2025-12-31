/*
  # Setup Admin Email - nithiyash2020@gmail.com

  ## Changes

  1. Admin Configuration
    - Pre-configure nithiyash2020@gmail.com as admin email
    - Create function to automatically grant admin privileges on signup
    - Ensure admin access to CRM features

  ## Security
    - Admin privileges are automatically assigned when this email signs up
    - User must still authenticate with their password

  ## Instructions
    - User should sign up with email: nithiyash2020@gmail.com
    - Password: Nithiyash123#
    - Admin privileges will be granted automatically
*/

-- Create or replace function to auto-assign admin role to specific email
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.customers (id, email, is_admin, created_at, updated_at)
  VALUES (
    NEW.id,
    NEW.email,
    CASE WHEN NEW.email = 'nithiyash2020@gmail.com' THEN true ELSE false END,
    now(),
    now()
  )
  ON CONFLICT (id) DO UPDATE SET
    is_admin = CASE WHEN NEW.email = 'nithiyash2020@gmail.com' THEN true ELSE EXCLUDED.is_admin END;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Drop existing trigger if it exists
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

-- Create trigger to handle new user signups
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Update existing customer record if it exists
UPDATE customers 
SET is_admin = true 
WHERE email = 'nithiyash2020@gmail.com';