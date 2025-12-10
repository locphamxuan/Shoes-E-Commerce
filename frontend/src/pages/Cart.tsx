import { useEffect } from 'react'
import { useDispatch, useSelector } from 'react-redux'
import { Link, useNavigate } from 'react-router-dom'
import { RootState } from '../store/store'
import { fetchCart, updateCartItem, removeCartItem } from '../store/slices/cartSlice'
import type { CartItem } from '../types'

const Cart = () => {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const { items, loading } = useSelector((state: RootState) => state.cart)
  const { user } = useSelector((state: RootState) => state.auth)

  useEffect(() => {
    if (user) {
      dispatch(fetchCart() as any)
    }
  }, [user, dispatch])

  const handleUpdateQuantity = async (cartItemId: number, newQuantity: number) => {
    try {
      if (newQuantity <= 0) {
        await dispatch(removeCartItem(cartItemId) as any)
      } else {
        await dispatch(updateCartItem({ cartItemId, quantity: newQuantity }) as any)
      }
    } catch (error) {
      console.error('Failed to update cart item:', error)
    }
  }

  const handleRemove = async (cartItemId: number) => {
    try {
      await dispatch(removeCartItem(cartItemId) as any)
    } catch (error) {
      console.error('Failed to remove cart item:', error)
    }
  }

  if (!user) {
    return (
      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-12 text-center">
        <h1 className="text-3xl font-bold text-gray-900 mb-4">Shopping Cart</h1>
        <p className="text-gray-600 mb-6">Please sign in to view and manage your cart.</p>
        <div className="flex justify-center gap-3">
          <Link
            to="/login"
            className="px-4 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600"
          >
            Sign in
          </Link>
          <Link
            to="/collection"
            className="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-semibold hover:border-gray-400"
          >
            Continue shopping
          </Link>
        </div>
      </div>
    )
  }

  if (loading) {
    return <div className="text-center py-12">Loading...</div>
  }

  if (!items || items.length === 0) {
    return (
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-6">Shopping Cart</h1>
        <div className="text-center py-12">
          <p className="text-gray-600 mb-4">Your cart is empty</p>
          <Link
            to="/collection"
            className="text-blue-500 hover:text-blue-600 font-semibold"
          >
            Continue Shopping
          </Link>
        </div>
      </div>
    )
  }

  const total = items.reduce(
    (sum: number, item: CartItem) => sum + (item.product?.price || 0) * (item.quantity || 0),
    0
  )

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <h1 className="text-3xl font-bold text-gray-900 mb-6">Shopping Cart</h1>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <div className="lg:col-span-2">
          <div className="bg-white rounded-lg shadow-md divide-y">
            {items.map((item: CartItem) => {
              const firstImage =
                item.product?.images?.split(',')[0]?.trim() || '/placeholder-shoe.jpg'
              const maxQuantity = item.product?.quantity || 0

              return (
                <div key={item.id} className="p-6 flex gap-6">
                  <img
                    src={firstImage}
                    alt={item.product?.productTitle || 'Product image'}
                    className="w-32 h-32 object-cover rounded"
                  />
                  <div className="flex-1">
                    <h3 className="text-lg font-semibold mb-2">
                      {item.product?.productTitle || 'Product'}
                    </h3>
                    <p className="text-gray-600 mb-2">{item.product?.brandName || ''}</p>
                    <p className="text-gray-600 mb-2">
                      Size: {item.size || 'N/A'} | Color: {item.color || 'N/A'}
                    </p>
                    <p className="text-xl font-bold text-blue-600">
                      ${(item.product?.price || 0).toFixed(2)}
                    </p>
                    {maxQuantity > 0 && item.quantity >= maxQuantity && (
                      <p className="text-sm text-orange-600 mt-1">
                        Maximum available: {maxQuantity}
                      </p>
                    )}
                  </div>
                  <div className="flex flex-col items-end gap-4">
                    <div className="flex items-center gap-2">
                      <button
                        onClick={() => handleUpdateQuantity(item.id, item.quantity - 1)}
                        className="px-3 py-1 border rounded hover:bg-gray-50"
                      >
                        -
                      </button>
                      <span className="w-12 text-center">{item.quantity}</span>
                      <button
                        onClick={() => handleUpdateQuantity(item.id, item.quantity + 1)}
                        disabled={item.quantity >= maxQuantity}
                        className="px-3 py-1 border rounded hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                      >
                        +
                      </button>
                    </div>
                    <button
                      onClick={() => handleRemove(item.id)}
                      className="text-red-500 hover:text-red-700"
                    >
                      Remove
                    </button>
                  </div>
                </div>
              )
            })}
          </div>
        </div>

        <div className="lg:col-span-1">
          <div className="bg-white rounded-lg shadow-md p-6 sticky top-4">
            <h2 className="text-xl font-semibold mb-4">Order Summary</h2>
            <div className="space-y-2 mb-4">
              <div className="flex justify-between">
                <span>Subtotal</span>
                <span>${total.toFixed(2)}</span>
              </div>
              <div className="flex justify-between">
                <span>Shipping</span>
                <span>$10.00</span>
              </div>
              <div className="border-t pt-2 flex justify-between font-bold text-lg">
                <span>Total</span>
                <span>${(total + 10).toFixed(2)}</span>
              </div>
            </div>
            <button
              onClick={() => navigate('/checkout')}
              disabled={!items || items.length === 0}
              className="w-full bg-blue-500 text-white py-3 rounded-lg font-semibold hover:bg-blue-600 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Proceed to Checkout
            </button>
          </div>
        </div>
      </div>
    </div>
  )
}

export default Cart

