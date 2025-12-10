import { useEffect, useState } from 'react'
import { useSearchParams, Link } from 'react-router-dom'
import { ordersApi } from '../services/api'
import type { Order } from '../types'

const PaymentResult = () => {
  const [searchParams] = useSearchParams()
  const [order, setOrder] = useState<Order | null>(null)
  const [loading, setLoading] = useState(true)
  const orderId = searchParams.get('orderId')
  const status = searchParams.get('status')

  useEffect(() => {
    const fetchOrder = async () => {
      if (orderId) {
        try {
          const response = await ordersApi.getOrder(parseInt(orderId))
          setOrder(response.data)
        } catch (error) {
          console.error('Failed to fetch order:', error)
        } finally {
          setLoading(false)
        }
      } else {
        setLoading(false)
      }
    }
    fetchOrder()
  }, [orderId])

  if (loading) {
    return <div className="text-center py-12">Loading...</div>
  }

  const isSuccess = status === 'success' || order?.status === 'Completed'

  return (
    <div className="max-w-2xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
      <div className="bg-white rounded-lg shadow-md p-8 text-center">
        {isSuccess ? (
          <>
            <div className="text-6xl text-green-500 mb-4">✓</div>
            <h1 className="text-3xl font-bold text-gray-900 mb-4">Payment Successful!</h1>
            <p className="text-gray-600 mb-6">
              Thank you for your purchase. Your order has been placed successfully.
            </p>
          </>
        ) : (
          <>
            <div className="text-6xl text-red-500 mb-4">✗</div>
            <h1 className="text-3xl font-bold text-gray-900 mb-4">Payment Failed</h1>
            <p className="text-gray-600 mb-6">
              There was an issue processing your payment. Please try again.
            </p>
          </>
        )}

        {order && (
          <div className="mt-6 p-4 bg-gray-50 rounded-lg text-left">
            <h2 className="font-semibold mb-2">Order Details</h2>
            <p className="text-sm text-gray-600">Order ID: {order.id}</p>
            <p className="text-sm text-gray-600">Status: {order.status}</p>
            <p className="text-sm text-gray-600">Total: ${order.totalAmount.toFixed(2)}</p>
            <p className="text-sm text-gray-600">Payment Method: {order.paymentMethod}</p>
          </div>
        )}

        <div className="mt-8 flex gap-4 justify-center">
          <Link
            to="/orders"
            className="px-6 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600"
          >
            View Orders
          </Link>
          <Link
            to="/collection"
            className="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg font-semibold hover:border-gray-400"
          >
            Continue Shopping
          </Link>
        </div>
      </div>
    </div>
  )
}

export default PaymentResult

