import axios from 'axios'
import type { AuthResponse, Product, CartItem, Order, User } from '../types'

const api = axios.create({
  baseURL: '/api',
  headers: {
    'Content-Type': 'application/json',
  },
})

api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('accessToken')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    return config
  },
  (error) => Promise.reject(error)
)

api.interceptors.response.use(
  (response) => response,
  async (error) => {
    const originalRequest = error.config

    if (error.response?.status === 401 && !originalRequest._retry) {
      originalRequest._retry = true

      try {
        const refreshToken = localStorage.getItem('refreshToken')
        if (refreshToken) {
          const response = await axios.post('/api/auth/refresh-token', {
            refreshToken,
          })
          const { accessToken, refreshToken: newRefreshToken } = response.data
          localStorage.setItem('accessToken', accessToken)
          localStorage.setItem('refreshToken', newRefreshToken)
          originalRequest.headers.Authorization = `Bearer ${accessToken}`
          return api(originalRequest)
        }
      } catch (refreshError) {
        localStorage.removeItem('accessToken')
        localStorage.removeItem('refreshToken')
        window.location.href = '/login'
        return Promise.reject(refreshError)
      }
    }

    return Promise.reject(error)
  }
)

export const authApi = {
  register: (data: { email: string; password: string; firstName: string; lastName: string; phoneNumber: string }) =>
    api.post<AuthResponse>('/auth/register', data),
  login: (data: { email: string; password: string }) =>
    api.post<AuthResponse>('/auth/login', data),
  getMe: () => api.get<User>('/auth/me'),
}

export const productsApi = {
  getAll: (params?: {
    brandName?: string
    shoeSize?: string
    minPrice?: number
    maxPrice?: number
    categoryId?: number
    searchTerm?: string
    page?: number
    pageSize?: number
  }) => api.get<Product[]>('/products', { params }),
  getById: (id: number) => api.get<Product>(`/products/${id}`),
  getBestSellers: (count?: number) => api.get<Product[]>(`/products/best-sellers?count=${count || 10}`),
}

export const cartApi = {
  getCart: () => api.get<CartItem[]>('/cart'),
  addToCart: (data: { productId: number; quantity: number; size: string; color: string }) =>
    api.post<CartItem>('/cart', data),
  updateCartItem: (cartItemId: number, quantity: number) =>
    api.put(`/cart/${cartItemId}`, quantity),
  removeCartItem: (cartItemId: number) => api.delete(`/cart/${cartItemId}`),
  clearCart: () => api.delete('/cart'),
}

export const ordersApi = {
  create: (data: { paymentMethod: string; shippingAddress: string; phoneNumber: string }) =>
    api.post<{ order: Order; paymentUrl?: string }>('/orders', data),
  getMyOrders: () => api.get<Order[]>('/orders'),
  getOrder: (id: number) => api.get<Order>(`/orders/${id}`),
  getVNPayStatus: () => api.get<{ isConfigured: boolean }>('/orders/vnpay-status'),
}

export const adminApi = {
  getAllOrders: () => api.get<Order[]>('/orders/all'),
  getAllUsers: () => api.get<User[]>('/users'),
  createProduct: (data: any) => api.post<Product>('/products', data),
  updateProduct: (id: number, data: any) => api.put<Product>(`/products/${id}`, data),
  deleteProduct: (id: number) => api.delete(`/products/${id}`),
  updateOrderStatus: (id: number, status: string) =>
    api.put<Order>(`/orders/${id}/status`, status),
}

export default api

