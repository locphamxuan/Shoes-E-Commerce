import { Navigate } from 'react-router-dom'
import { useSelector } from 'react-redux'
import { RootState } from '../store/store'
import { useEffect, useState } from 'react'
import type { User } from '../types'

interface ProtectedRouteProps {
  children: React.ReactNode
  requiredRole?: string
}

const ProtectedRoute = ({ children, requiredRole }: ProtectedRouteProps) => {
  const { user: reduxUser } = useSelector((state: RootState) => state.auth)
  const [user, setUser] = useState<User | null>(reduxUser)

  // Sync with localStorage in case Redux state hasn't updated yet
  useEffect(() => {
    if (reduxUser) {
      setUser(reduxUser)
    } else {
      // Try to get from localStorage
      const storedUser = localStorage.getItem('user')
      if (storedUser) {
        try {
          const parsedUser = JSON.parse(storedUser)
          setUser(parsedUser)
        } catch (e) {
          console.error('Failed to parse stored user:', e)
        }
      }
    }
  }, [reduxUser])

  // Debug logging
  console.log('ProtectedRoute - User from Redux:', reduxUser)
  console.log('ProtectedRoute - User state:', user)
  console.log('ProtectedRoute - Required Role:', requiredRole)
  console.log('ProtectedRoute - User Role:', user?.role)

  if (!user) {
    console.log('ProtectedRoute - No user, redirecting to login')
    return <Navigate to="/login" replace />
  }

  if (requiredRole && user.role !== requiredRole) {
    console.log(`ProtectedRoute - Role mismatch. Required: ${requiredRole}, User: ${user.role}`)
    return (
      <div className="max-w-md mx-auto px-4 sm:px-6 lg:px-8 py-12 text-center">
        <h1 className="text-2xl font-bold text-red-600 mb-4">Access Denied</h1>
        <p className="text-gray-600 mb-4">
          You don't have permission to access this page.
        </p>
        <p className="text-sm text-gray-500 mb-6">
          Required role: <strong>{requiredRole}</strong><br />
          Your role: <strong>{user.role || 'Unknown'}</strong>
        </p>
        <button
          onClick={() => window.history.back()}
          className="px-4 py-2 bg-blue-500 text-white rounded-lg hover:bg-blue-600"
        >
          Go Back
        </button>
      </div>
    )
  }

  return <>{children}</>
}

export default ProtectedRoute

