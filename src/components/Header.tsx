import { ShoppingCart, User, LogOut, Package, Users, BarChart, Store } from 'lucide-react';
import { useAuth } from '../contexts/AuthContext';

interface HeaderProps {
  cartCount: number;
  onCartClick: () => void;
  onAuthClick: () => void;
  onCRMClick: () => void;
}

export function Header({ cartCount, onCartClick, onAuthClick, onCRMClick }: HeaderProps) {
  const { user, isAdmin, signOut } = useAuth();

  const handleLogout = async () => {
    try {
      await signOut();
    } catch (error) {
      console.error('Error signing out:', error);
    }
  };

  const scrollToSection = (id: string) => {
    const element = document.getElementById(id);
    if (element) {
      element.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  };

  return (
    <header className="bg-gradient-to-r from-slate-900 to-slate-800 text-white shadow-lg sticky top-0 z-50">
      <div className="container mx-auto px-4">
        <div className="flex items-center justify-between py-4">
          <div className="flex items-center space-x-3">
            <img
              src="/whatsapp_image_2025-12-31_at_5.04.08_am.jpeg"
              alt="NIFS Logo"
              className="h-12 w-12 object-contain"
            />
            <div>
              <h1 className="text-2xl font-bold">NITHIYASH</h1>
              <p className="text-xs text-gray-300">Refurbished Electronics</p>
            </div>
          </div>

          <nav className="hidden md:flex items-center space-x-4">
            <button onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })} className="hover:text-blue-400 transition font-medium">Home</button>
            <button
              onClick={() => scrollToSection('shop')}
              className="flex items-center space-x-1 px-4 py-2 bg-blue-600 hover:bg-blue-700 rounded-lg transition font-medium"
            >
              <Store className="h-4 w-4" />
              <span>Shop</span>
            </button>
            <button onClick={() => scrollToSection('about')} className="hover:text-blue-400 transition font-medium">About</button>
            <button onClick={() => scrollToSection('contact')} className="hover:text-blue-400 transition font-medium">Contact</button>
          </nav>

          <div className="flex items-center space-x-4">
            {user && isAdmin && (
              <button
                onClick={onCRMClick}
                className="flex items-center space-x-1 px-3 py-2 rounded-lg bg-blue-600 hover:bg-blue-700 transition"
              >
                <BarChart className="h-5 w-5" />
                <span className="hidden sm:inline">Admin</span>
              </button>
            )}

            <button
              onClick={onCartClick}
              className="relative flex items-center space-x-1 px-3 py-2 rounded-lg bg-slate-700 hover:bg-slate-600 transition"
            >
              <ShoppingCart className="h-5 w-5" />
              <span className="hidden sm:inline">Cart</span>
              {cartCount > 0 && (
                <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs font-bold rounded-full h-6 w-6 flex items-center justify-center">
                  {cartCount}
                </span>
              )}
            </button>

            {user ? (
              <button
                onClick={handleLogout}
                className="flex items-center space-x-1 px-3 py-2 rounded-lg bg-slate-700 hover:bg-slate-600 transition"
              >
                <LogOut className="h-5 w-5" />
                <span className="hidden sm:inline">Logout</span>
              </button>
            ) : (
              <button
                onClick={onAuthClick}
                className="flex items-center space-x-1 px-3 py-2 rounded-lg bg-blue-600 hover:bg-blue-700 transition"
              >
                <User className="h-5 w-5" />
                <span className="hidden sm:inline">Login</span>
              </button>
            )}
          </div>
        </div>
      </div>

      <div className="bg-slate-800 border-t border-slate-700">
        <div className="container mx-auto px-4 py-3">
          <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between text-sm">
            <div className="flex items-center space-x-2 mb-2 sm:mb-0">
              <Package className="h-4 w-4 text-blue-400" />
              <span>City Complex, 66, Thirumalai Road, T.Nagar, Chennai-600017</span>
            </div>
            <div className="flex items-center space-x-4 text-gray-300">
              <span>📞 8595438966, 9871234220</span>
              <span>✉️ nithiyash2020@gmail.com</span>
            </div>
          </div>
        </div>
      </div>
    </header>
  );
}
