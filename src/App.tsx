import { useState, useEffect } from 'react';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { supabase } from './lib/supabase';
import { Header } from './components/Header';
import { NewYearSlider } from './components/NewYearSlider';
import { CategoryFilter } from './components/CategoryFilter';
import { ProductGrid } from './components/ProductGrid';
import { CartModal } from './components/CartModal';
import { CheckoutModal } from './components/CheckoutModal';
import { AuthModal } from './components/AuthModal';
import { CRMDashboard } from './components/CRMDashboard';
import { Database } from './types/database';

type Category = Database['public']['Tables']['categories']['Row'];
type Product = Database['public']['Tables']['products']['Row'];
type CartItem = {
  id: string;
  product: Product;
  quantity: number;
};

function AppContent() {
  const { user, loading: authLoading } = useAuth();
  const [categories, setCategories] = useState<Category[]>([]);
  const [products, setProducts] = useState<Product[]>([]);
  const [selectedCategory, setSelectedCategory] = useState<string | null>(null);
  const [cartItems, setCartItems] = useState<CartItem[]>([]);
  const [isCartOpen, setIsCartOpen] = useState(false);
  const [isCheckoutOpen, setIsCheckoutOpen] = useState(false);
  const [isAuthOpen, setIsAuthOpen] = useState(false);
  const [isCRMOpen, setIsCRMOpen] = useState(false);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadCategories();
    loadProducts();
    if (user) {
      loadCart();
    }
  }, [user]);

  useEffect(() => {
    loadProducts();
  }, [selectedCategory]);

  const loadCategories = async () => {
    try {
      const { data } = await supabase
        .from('categories')
        .select('*')
        .order('name');
      setCategories(data || []);
    } catch (error) {
      console.error('Error loading categories:', error);
    }
  };

  const loadProducts = async () => {
    setLoading(true);
    try {
      let query = supabase
        .from('products')
        .select('*')
        .eq('is_active', true);

      if (selectedCategory) {
        query = query.eq('category_id', selectedCategory);
      }

      const { data } = await query.order('is_featured', { ascending: false });
      setProducts(data || []);
    } catch (error) {
      console.error('Error loading products:', error);
    } finally {
      setLoading(false);
    }
  };

  const loadCart = async () => {
    if (!user) return;

    try {
      const { data } = await supabase
        .from('cart_items')
        .select('id, quantity, product:products(*)')
        .eq('user_id', user.id);

      setCartItems((data || []).map(item => ({
        id: item.id,
        product: item.product as Product,
        quantity: item.quantity,
      })));
    } catch (error) {
      console.error('Error loading cart:', error);
    }
  };

  const handleAddToCart = async (productId: string) => {
    if (!user) {
      setIsAuthOpen(true);
      return;
    }

    try {
      const existingItem = cartItems.find(item => item.product.id === productId);

      if (existingItem) {
        const { error } = await supabase
          .from('cart_items')
          .update({ quantity: existingItem.quantity + 1 })
          .eq('id', existingItem.id);

        if (error) throw error;
      } else {
        const { error } = await supabase
          .from('cart_items')
          .insert({
            user_id: user.id,
            product_id: productId,
            quantity: 1,
          });

        if (error) throw error;
      }

      loadCart();
    } catch (error) {
      console.error('Error adding to cart:', error);
    }
  };

  const handleUpdateQuantity = async (itemId: string, quantity: number) => {
    try {
      const { error } = await supabase
        .from('cart_items')
        .update({ quantity })
        .eq('id', itemId);

      if (error) throw error;
      loadCart();
    } catch (error) {
      console.error('Error updating quantity:', error);
    }
  };

  const handleRemoveItem = async (itemId: string) => {
    try {
      const { error } = await supabase
        .from('cart_items')
        .delete()
        .eq('id', itemId);

      if (error) throw error;
      loadCart();
    } catch (error) {
      console.error('Error removing item:', error);
    }
  };

  const handleCheckout = () => {
    if (!user) {
      setIsAuthOpen(true);
      return;
    }
    setIsCartOpen(false);
    setIsCheckoutOpen(true);
  };

  const handlePlaceOrder = async (orderData: any) => {
    if (!user) return;

    const subtotal = cartItems.reduce((sum, item) => sum + item.product.price * item.quantity, 0);
    const tax = subtotal * 0.18;
    const shipping = subtotal > 5000 ? 0 : 200;
    const total = subtotal + tax + shipping;

    const orderNumber = `ORD-${Date.now()}`;

    const { data: order, error: orderError } = await supabase
      .from('orders')
      .insert({
        order_number: orderNumber,
        customer_id: user.id,
        status: 'pending',
        subtotal,
        tax,
        shipping,
        total,
        shipping_name: orderData.fullName,
        shipping_phone: orderData.phone,
        shipping_address: orderData.address,
        shipping_city: orderData.city,
        shipping_state: orderData.state,
        shipping_pincode: orderData.pincode,
        payment_method: orderData.paymentMethod,
        payment_status: 'pending',
      })
      .select()
      .single();

    if (orderError) throw orderError;

    const orderItems = cartItems.map(item => ({
      order_id: order.id,
      product_id: item.product.id,
      product_name: item.product.name,
      quantity: item.quantity,
      unit_price: item.product.price,
      total_price: item.product.price * item.quantity,
    }));

    const { error: itemsError } = await supabase
      .from('order_items')
      .insert(orderItems);

    if (itemsError) throw itemsError;

    const { error: deleteError } = await supabase
      .from('cart_items')
      .delete()
      .eq('user_id', user.id);

    if (deleteError) throw deleteError;

    const { error: customerError } = await supabase
      .from('customers')
      .update({
        full_name: orderData.fullName,
        phone: orderData.phone,
        address: orderData.address,
        city: orderData.city,
        state: orderData.state,
        pincode: orderData.pincode,
        total_orders: supabase.rpc('increment', { row_id: user.id }),
        total_spent: subtotal,
      })
      .eq('id', user.id);

    loadCart();
  };

  const subtotal = cartItems.reduce((sum, item) => sum + item.product.price * item.quantity, 0);
  const tax = subtotal * 0.18;
  const shipping = subtotal > 5000 ? 0 : 200;
  const total = subtotal + tax + shipping;

  if (authLoading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-gray-50 to-gray-100">
      <Header
        cartCount={cartItems.reduce((sum, item) => sum + item.quantity, 0)}
        onCartClick={() => setIsCartOpen(true)}
        onAuthClick={() => setIsAuthOpen(true)}
        onCRMClick={() => setIsCRMOpen(true)}
      />

      <main className="container mx-auto px-4 py-8">
        <section className="mb-12">
          <NewYearSlider />
        </section>

        <section className="mb-12 text-center">
          <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
            Premium Refurbished Electronics
          </h2>
          <p className="text-xl text-gray-600 max-w-3xl mx-auto">
            Quality tested laptops, desktops, servers, and accessories with warranty.
            Save money without compromising on performance.
          </p>
        </section>

        <section id="shop">
          <CategoryFilter
            categories={categories}
            selectedCategory={selectedCategory}
            onSelectCategory={setSelectedCategory}
          />

          <div id="products">
            {loading ? (
              <div className="text-center py-12">
                <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
                <p className="text-gray-500 mt-4">Loading products...</p>
              </div>
            ) : (
              <ProductGrid products={products} onAddToCart={handleAddToCart} />
            )}
          </div>
        </section>

        <section id="about" className="mt-16 bg-white rounded-lg shadow-md p-8">
          <h3 className="text-3xl font-bold text-gray-900 mb-4">About Nithiyash</h3>
          <p className="text-gray-600 mb-4 leading-relaxed">
            We specialize in providing high-quality refurbished electronics including laptops,
            desktops, servers, antivirus software, CCTV systems, and accessories. Each product
            is thoroughly tested and comes with a warranty for your peace of mind.
          </p>
          <p className="text-gray-600 leading-relaxed">
            Our commitment is to deliver excellent value while maintaining the highest standards
            of quality and customer service.
          </p>
        </section>

        <section id="contact" className="mt-8 bg-gradient-to-r from-blue-600 to-blue-700 text-white rounded-lg shadow-md p-8">
          <h3 className="text-3xl font-bold mb-6">Contact Us</h3>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <h4 className="font-semibold mb-2 text-xl">Visit Our Store</h4>
              <p className="text-blue-100">
                City Complex, 66, Thirumalai Road<br />
                T.Nagar, Chennai - 600017<br />
                Tamil Nadu, India
              </p>
            </div>
            <div>
              <h4 className="font-semibold mb-2 text-xl">Get In Touch</h4>
              <p className="text-blue-100">
                Phone: 8595438966, 9871234220<br />
                Email: nithiyash2020@gmail.com<br />
                Open: Mon-Sat, 10:00 AM - 8:00 PM
              </p>
            </div>
          </div>
        </section>
      </main>

      <footer className="bg-slate-900 text-white py-8 mt-16">
        <div className="container mx-auto px-4 text-center">
          <p className="text-gray-400">
            &copy; 2024 Nithiyash. All rights reserved. Premium Refurbished Electronics.
          </p>
        </div>
      </footer>

      <CartModal
        isOpen={isCartOpen}
        onClose={() => setIsCartOpen(false)}
        cartItems={cartItems}
        onUpdateQuantity={handleUpdateQuantity}
        onRemoveItem={handleRemoveItem}
        onCheckout={handleCheckout}
      />

      <CheckoutModal
        isOpen={isCheckoutOpen}
        onClose={() => setIsCheckoutOpen(false)}
        total={total}
        onPlaceOrder={handlePlaceOrder}
      />

      <AuthModal
        isOpen={isAuthOpen}
        onClose={() => setIsAuthOpen(false)}
      />

      <CRMDashboard
        isOpen={isCRMOpen}
        onClose={() => setIsCRMOpen(false)}
      />
    </div>
  );
}

export default function App() {
  return (
    <AuthProvider>
      <AppContent />
    </AuthProvider>
  );
}
