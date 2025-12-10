import { useState, useEffect } from 'react'
import { useDispatch, useSelector } from 'react-redux'
import { Link, useNavigate } from 'react-router-dom'
import { RootState } from '../store/store'
import { login, clearError } from '../store/slices/authSlice'

const Login = () => {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const { loading, error, user } = useSelector((state: RootState) => state.auth)
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')

  // Redirect after successful login
  useEffect(() => {
    if (user) {
      console.log('User logged in, role:', user.role)
      if (user.role === 'Admin') {
        console.log('Redirecting to admin dashboard')
        navigate('/admin', { replace: true })
      } else {
        console.log('Redirecting to home')
        navigate('/', { replace: true })
      }
    }
  }, [user, navigate])

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    dispatch(clearError())
    try {
      const result = await dispatch(login({ email, password }) as any)
      
      // Check if login was successful
      if (login.fulfilled.match(result)) {
        const userData = result.payload.user
        console.log('Login successful, user:', userData)
        console.log('User role:', userData?.role)
        // Navigation will be handled by useEffect when user state updates
      } else if (login.rejected.match(result)) {
        console.error('Login rejected:', result.payload || result.error)
      }
    } catch (error) {
      console.error('Login failed:', error)
    }
  }
  
  // Debug: Log current user state
  useEffect(() => {
    const storedUser = localStorage.getItem('user')
    if (storedUser) {
      console.log('Stored user:', JSON.parse(storedUser))
    }
  }, [])

  return (
    <div className="max-w-md mx-auto px-4 sm:px-6 lg:px-8 py-12">
      <h1 className="text-3xl font-bold text-gray-900 mb-6 text-center">Sign In</h1>
      <form onSubmit={handleSubmit} className="bg-white rounded-lg shadow-md p-6">
        {error && (
          <div className="mb-4 p-3 bg-red-50 border border-red-200 rounded text-red-700 text-sm">
            {error}
          </div>
        )}
        <div className="mb-4">
          <label className="block text-sm font-medium text-gray-700 mb-2">Email</label>
          <input
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            required
            className="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>
        <div className="mb-6">
          <label className="block text-sm font-medium text-gray-700 mb-2">Password</label>
          <input
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            required
            className="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>
        <button
          type="submit"
          disabled={loading}
          className="w-full bg-blue-500 text-white py-3 rounded-lg font-semibold hover:bg-blue-600 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          {loading ? 'Signing in...' : 'Sign In'}
        </button>
        <p className="mt-4 text-center text-sm text-gray-600">
          Don't have an account?{' '}
          <Link to="/register" className="text-blue-500 hover:text-blue-600 font-semibold">
            Sign up
          </Link>
        </p>
      </form>
    </div>
  )
}

export default Login

