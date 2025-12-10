import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { productsApi } from '../services/api'
import type { Product } from '../types'

const Home = () => {
  const [bestSellers, setBestSellers] = useState<Product[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchBestSellers = async () => {
      try {
        const response = await productsApi.getBestSellers(8)
        setBestSellers(response.data)
      } catch (error) {
        console.error('Failed to fetch best sellers:', error)
      } finally {
        setLoading(false)
      }
    }
    fetchBestSellers()
  }, [])

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div className="text-center mb-12">
        <h1 className="text-4xl font-bold text-gray-900 mb-4">
          Welcome to Shoes Store
        </h1>
        <p className="text-xl text-gray-600">
          Discover the latest collection of premium footwear
        </p>
      </div>

      <div className="bg-gradient-to-r from-blue-500 to-purple-600 text-white rounded-lg p-8 mb-12 text-center">
        <h2 className="text-3xl font-bold mb-4">Special Promotion</h2>
        <p className="text-xl mb-6">Get 20% off on all Nike and Adidas shoes!</p>
        <Link
          to="/collection"
          className="bg-white text-blue-600 px-6 py-3 rounded-lg font-semibold hover:bg-gray-100 inline-block"
        >
          Shop Now
        </Link>
      </div>

      <div className="mb-12">
        <h2 className="text-3xl font-bold text-gray-900 mb-6">Best Sellers</h2>
        {loading ? (
          <div className="text-center py-12">Loading...</div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
            {bestSellers.map((product) => (
              <Link
                key={product.id}
                to={`/product/${product.id}`}
                className="bg-white rounded-lg shadow-md overflow-hidden hover:shadow-lg transition-shadow"
              >
                <img
                  src={product.images.split(',')[0] || '/placeholder-shoe.jpg'}
                  alt={product.productTitle}
                  className="w-full h-64 object-cover"
                  onError={(e) => {
                    const target = e.target as HTMLImageElement
                    target.src = 'https://via.placeholder.com/400x400/cccccc/666666?text=Shoe+Image'
                  }}
                />
                <div className="p-4">
                  <h3 className="font-semibold text-lg mb-2">{product.productTitle}</h3>
                  <p className="text-gray-600 mb-2">{product.brandName}</p>
                  <p className="text-2xl font-bold text-blue-600">
                    ${product.price.toFixed(2)}
                  </p>
                </div>
              </Link>
            ))}
          </div>
        )}
      </div>
    </div>
  )
}

export default Home

