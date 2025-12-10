export interface User {
  id: number
  email: string
  firstName: string
  lastName: string
  role: string
}

export interface Product {
  id: number
  productTitle: string
  description: string
  price: number
  quantity: number
  brandName: string
  shoeSize: string
  categoryId: number
  categoryName: string
  images: string
  createdAt: string
}

export interface CartItem {
  id: number
  product: Product
  quantity: number
  size: string
  color: string
}

export interface Order {
  id: number
  status: string
  paymentMethod: string
  totalAmount: number
  shippingAddress: string
  phoneNumber: string
  createdAt: string
  orderItems: OrderItem[]
}

export interface OrderItem {
  id: number
  productId: number
  productTitle: string
  productImage: string
  quantity: number
  price: number
  size: string
  color: string
}

export interface AuthResponse {
  accessToken: string
  refreshToken: string
  user: User
}

