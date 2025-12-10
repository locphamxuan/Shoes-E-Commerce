import { Outlet, Link, useNavigate } from 'react-router-dom'
import { useSelector, useDispatch } from 'react-redux'
import { RootState } from '../store/store'
import { logout } from '../store/slices/authSlice'
import { fetchCart } from '../store/slices/cartSlice'
import { useEffect } from 'react'

const Layout = () => {
  const { user } = useSelector((state: RootState) => state.auth)
  const { items } = useSelector((state: RootState) => state.cart)
  const dispatch = useDispatch()
  const navigate = useNavigate()

  useEffect(() => {
    if (user) {
      dispatch(fetchCart() as any)
    }
  }, [user, dispatch])

  const handleLogout = () => {
    dispatch(logout())
    navigate('/')
  }

  const cartItemCount = items.reduce((sum, item) => sum + item.quantity, 0)

  return (
    <div className="min-h-screen flex flex-col">
      <nav className="bg-white shadow-md">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between h-16">
            <div className="flex items-center">
              <Link to="/" className="text-2xl font-bold text-gray-800">
                Shoes Store
              </Link>
            </div>
            <div className="flex items-center space-x-4">
              <Link to="/collection" className="text-gray-700 hover:text-gray-900">
                Collection
              </Link>
              <Link to="/cart" className="relative text-gray-700 hover:text-gray-900">
                Cart
                {cartItemCount > 0 && (
                  <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center">
                    {cartItemCount}
                  </span>
                )}
              </Link>
              {user ? (
                <>
                  {user.role === 'Admin' && (
                    <Link to="/admin" className="text-gray-700 hover:text-gray-900">
                      Admin
                    </Link>
                  )}
                  <Link to="/orders" className="text-gray-700 hover:text-gray-900">
                    Orders
                  </Link>
                  <Link to="/profile" className="text-gray-700 hover:text-gray-900">
                    Profile
                  </Link>
                  <button
                    onClick={handleLogout}
                    className="text-gray-700 hover:text-gray-900"
                  >
                    Logout
                  </button>
                </>
              ) : (
                <>
                  <Link to="/login" className="text-gray-700 hover:text-gray-900">
                    Login
                  </Link>
                  <Link
                    to="/register"
                    className="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600"
                  >
                    Register
                  </Link>
                </>
              )}
            </div>
          </div>
        </div>
      </nav>
      <main className="flex-1">
        <Outlet />
      </main>
      <footer className="bg-gray-800 text-white py-8 mt-12">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
          <p>&copy; 2024 Shoes Store. All rights reserved.</p>
        </div>
      </footer>
    </div>
  )
}

export default Layout

