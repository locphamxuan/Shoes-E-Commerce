import { useState, useEffect } from 'react'
import { useDispatch, useSelector } from 'react-redux'
import { useNavigate } from 'react-router-dom'
import { RootState } from '../store/store'
import { fetchCart, clearCart } from '../store/slices/cartSlice'
import { ordersApi } from '../services/api'

const Checkout = () => {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const { items } = useSelector((state: RootState) => state.cart)
  const { user } = useSelector((state: RootState) => state.auth)
  const [shippingAddress, setShippingAddress] = useState('')
  const [phoneNumber, setPhoneNumber] = useState('')
  const [paymentMethod, setPaymentMethod] = useState('COD')
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [vnpayEnabled, setVnpayEnabled] = useState(false)

  useEffect(() => {
    if (user) {
      setPhoneNumber(user.email)
      dispatch(fetchCart() as any)
    }
    
    // Check VNPay configuration status
    const checkVNPayStatus = async () => {
      try {
        const response = await ordersApi.getVNPayStatus()
        setVnpayEnabled(response.data.isConfigured)
      } catch (error) {
        console.error('Failed to check VNPay status:', error)
        setVnpayEnabled(false)
      }
    }
    
    checkVNPayStatus()
  }, [user, dispatch])

  const total = items.reduce(
    (sum, item) => sum + (item.product?.price || 0) * (item.quantity || 0),
    0
  )

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    if (!shippingAddress || !phoneNumber) {
      alert('Please fill in all fields')
      return
    }

    setLoading(true)
    setError(null)
    try {
      const response = await ordersApi.create({
        paymentMethod,
        shippingAddress,
        phoneNumber,
      })
      const { order, paymentUrl } = response.data

      if (paymentMethod === 'VNPay' && paymentUrl) {
        window.location.href = paymentUrl
      } else {
        dispatch(clearCart() as any)
        navigate(`/payment-result?orderId=${order.id}&status=success`)
      }
    } catch (error: any) {
      console.error('Failed to create order:', error)
      const errorMessage = error.response?.data?.error || error.response?.data?.message || 'Failed to create order. Please try again.'
      setError(errorMessage)
      
      // If VNPay is not configured and user tried to use it, reset to COD
      if (paymentMethod === 'VNPay' && (errorMessage.includes('VNPay') || errorMessage.includes('chưa được cấu hình'))) {
        setPaymentMethod('COD')
      }
    } finally {
      setLoading(false)
    }
  }

  if (!items || items.length === 0) {
    return (
      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-12 text-center">
        <h1 className="text-3xl font-bold text-gray-900 mb-4">Checkout</h1>
        <p className="text-gray-600 mb-6">Your cart is empty</p>
        <button
          onClick={() => navigate('/collection')}
          className="px-6 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600"
        >
          Continue Shopping
        </button>
      </div>
    )
  }

  return (
    <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <h1 className="text-3xl font-bold text-gray-900 mb-6">Checkout</h1>

      {error && (
        <div className="mb-4 p-4 bg-red-50 border border-red-200 rounded-lg text-red-700">
          {error}
          {error.includes('VNPay') && (
            <div className="mt-2 text-sm">
              <p>Vui lòng chọn phương thức thanh toán COD hoặc liên hệ admin để cấu hình VNPay trong appsettings.json.</p>
            </div>
          )}
        </div>
      )}

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        <div>
          <form onSubmit={handleSubmit} className="bg-white rounded-lg shadow-md p-6">
            <h2 className="text-xl font-semibold mb-4">Shipping Information</h2>
            <div className="mb-4">
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Shipping Address
              </label>
              <textarea
                value={shippingAddress}
                onChange={(e) => setShippingAddress(e.target.value)}
                required
                rows={3}
                className="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div className="mb-4">
              <label className="block text-sm font-medium text-gray-700 mb-2">Phone Number</label>
              <input
                type="tel"
                value={phoneNumber}
                onChange={(e) => setPhoneNumber(e.target.value)}
                required
                className="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Payment Method</label>
              <select
                value={paymentMethod}
                onChange={(e) => setPaymentMethod(e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              >
                <option value="COD">Cash on Delivery (COD)</option>
                <option value="VNPay">VNPay</option>
              </select>
              {!vnpayEnabled && paymentMethod === 'VNPay' && (
                <p className="mt-2 text-sm text-yellow-600 bg-yellow-50 p-2 rounded">
                  ⚠️ VNPay chưa được cấu hình đầy đủ. Bạn vẫn có thể chọn VNPay để test, nhưng thanh toán sẽ không thành công cho đến khi admin cấu hình VNPay trong appsettings.json.
                </p>
              )}
            </div>
            <button
              type="submit"
              disabled={loading}
              className="w-full bg-blue-500 text-white py-3 rounded-lg font-semibold hover:bg-blue-600 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {loading ? 'Processing...' : 'Place Order'}
            </button>
          </form>
        </div>

        <div>
          <div className="bg-white rounded-lg shadow-md p-6 sticky top-4">
            <h2 className="text-xl font-semibold mb-4">Order Summary</h2>
            <div className="space-y-2 mb-4">
              {items.map((item) => (
                <div key={item.id} className="flex justify-between text-sm">
                  <span>
                    {item.product?.productTitle} x {item.quantity}
                  </span>
                  <span>${((item.product?.price || 0) * item.quantity).toFixed(2)}</span>
                </div>
              ))}
            </div>
            <div className="border-t pt-2 space-y-2">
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
          </div>
        </div>
      </div>
    </div>
  )
}

export default Checkout

