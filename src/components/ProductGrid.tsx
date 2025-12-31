import { ShoppingCart, Star, CheckCircle } from 'lucide-react';
import { Database } from '../types/database';

type Product = Database['public']['Tables']['products']['Row'];

interface ProductGridProps {
  products: Product[];
  onAddToCart: (productId: string) => void;
}

export function ProductGrid({ products, onAddToCart }: ProductGridProps) {
  if (products.length === 0) {
    return (
      <div className="text-center py-12">
        <p className="text-gray-500 text-lg">No products available</p>
      </div>
    );
  }

  return (
    <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
      {products.map((product) => (
        <div
          key={product.id}
          className="bg-white rounded-xl shadow-md hover:shadow-xl transition-all duration-300 overflow-hidden group"
        >
          <div className="relative overflow-hidden h-48 bg-gray-100">
            <img
              src={product.images[0] || 'https://images.pexels.com/photos/303383/pexels-photo-303383.jpeg?auto=compress&cs=tinysrgb&w=400'}
              alt={product.name}
              className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-300"
            />
            {product.is_featured && (
              <div className="absolute top-2 left-2 bg-yellow-500 text-white px-3 py-1 rounded-full text-xs font-bold">
                Featured
              </div>
            )}
            {product.original_price && (
              <div className="absolute top-2 right-2 bg-red-500 text-white px-3 py-1 rounded-full text-xs font-bold">
                {Math.round(((product.original_price - product.price) / product.original_price) * 100)}% OFF
              </div>
            )}
          </div>

          <div className="p-4">
            <div className="flex items-start justify-between mb-2">
              <h3 className="font-semibold text-gray-900 text-lg line-clamp-2 flex-1">
                {product.name}
              </h3>
            </div>

            <div className="flex items-center space-x-1 mb-2">
              {[...Array(5)].map((_, i) => (
                <Star key={i} className="h-4 w-4 fill-yellow-400 text-yellow-400" />
              ))}
              <span className="text-sm text-gray-600 ml-1">(4.5)</span>
            </div>

            <p className="text-gray-600 text-sm mb-3 line-clamp-2">
              {product.description}
            </p>

            <div className="flex items-center space-x-2 mb-3">
              <span className="inline-flex items-center space-x-1 text-xs px-2 py-1 bg-green-100 text-green-700 rounded-full">
                <CheckCircle className="h-3 w-3" />
                <span>{product.condition}</span>
              </span>
              <span className="text-xs px-2 py-1 bg-blue-100 text-blue-700 rounded-full">
                {product.warranty_months}M Warranty
              </span>
            </div>

            <div className="flex items-baseline space-x-2 mb-3">
              <span className="text-2xl font-bold text-gray-900">
                ₹{product.price.toLocaleString()}
              </span>
              {product.original_price && (
                <span className="text-sm text-gray-500 line-through">
                  ₹{product.original_price.toLocaleString()}
                </span>
              )}
            </div>

            <div className="flex items-center justify-between">
              <span className={`text-sm ${product.stock_quantity > 0 ? 'text-green-600' : 'text-red-600'}`}>
                {product.stock_quantity > 0 ? `${product.stock_quantity} in stock` : 'Out of stock'}
              </span>
              <button
                onClick={() => onAddToCart(product.id)}
                disabled={product.stock_quantity === 0}
                className="flex items-center space-x-2 bg-blue-600 hover:bg-blue-700 disabled:bg-gray-400 disabled:cursor-not-allowed text-white px-4 py-2 rounded-lg transition font-medium"
              >
                <ShoppingCart className="h-4 w-4" />
                <span>Add</span>
              </button>
            </div>
          </div>
        </div>
      ))}
    </div>
  );
}
