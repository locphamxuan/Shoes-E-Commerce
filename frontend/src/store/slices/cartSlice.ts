import { createSlice, createAsyncThunk, PayloadAction } from '@reduxjs/toolkit'
import { cartApi } from '../../services/api'
import type { CartItem } from '../../types'

interface CartState {
  items: CartItem[]
  loading: boolean
  error: string | null
}

const loadCartFromStorage = (): CartItem[] => {
  try {
    const stored = localStorage.getItem('cart')
    return stored ? JSON.parse(stored) : []
  } catch {
    return []
  }
}

const initialState: CartState = {
  items: loadCartFromStorage(),
  loading: false,
  error: null,
}

export const fetchCart = createAsyncThunk('cart/fetchCart', async (_, { rejectWithValue }) => {
  try {
    const response = await cartApi.getCart()
    return response.data
  } catch (error: any) {
    return rejectWithValue(error.response?.data?.message || 'Failed to fetch cart')
  }
})

export const addToCart = createAsyncThunk(
  'cart/addToCart',
  async (data: { productId: number; quantity: number; size: string; color: string }, { rejectWithValue }) => {
    try {
      const response = await cartApi.addToCart(data)
      return response.data
    } catch (error: any) {
      return rejectWithValue(error.response?.data?.message || 'Failed to add to cart')
    }
  }
)

export const updateCartItem = createAsyncThunk(
  'cart/updateCartItem',
  async ({ cartItemId, quantity }: { cartItemId: number; quantity: number }, { rejectWithValue }) => {
    try {
      await cartApi.updateCartItem(cartItemId, quantity)
      return { cartItemId, quantity }
    } catch (error: any) {
      return rejectWithValue(error.response?.data?.message || 'Failed to update cart item')
    }
  }
)

export const removeCartItem = createAsyncThunk(
  'cart/removeCartItem',
  async (cartItemId: number, { rejectWithValue }) => {
    try {
      await cartApi.removeCartItem(cartItemId)
      return cartItemId
    } catch (error: any) {
      return rejectWithValue(error.response?.data?.message || 'Failed to remove cart item')
    }
  }
)

export const clearCart = createAsyncThunk('cart/clearCart', async (_, { rejectWithValue }) => {
  try {
    await cartApi.clearCart()
    return []
  } catch (error: any) {
    return rejectWithValue(error.response?.data?.message || 'Failed to clear cart')
  }
})

const cartSlice = createSlice({
  name: 'cart',
  initialState,
  reducers: {
    setCartItems: (state, action: PayloadAction<CartItem[]>) => {
      state.items = action.payload
      localStorage.setItem('cart', JSON.stringify(action.payload))
    },
  },
  extraReducers: (builder) => {
    builder
      .addCase(fetchCart.pending, (state) => {
        state.loading = true
      })
      .addCase(fetchCart.fulfilled, (state, action: PayloadAction<CartItem[]>) => {
        state.loading = false
        state.items = action.payload
        localStorage.setItem('cart', JSON.stringify(action.payload))
      })
      .addCase(fetchCart.rejected, (state, action) => {
        state.loading = false
        state.error = action.payload as string
      })
      .addCase(addToCart.fulfilled, (state, action: PayloadAction<CartItem>) => {
        const existingIndex = state.items.findIndex(
          (item) =>
            item.id === action.payload.id ||
            (item.product.id === action.payload.product.id &&
              item.size === action.payload.size &&
              item.color === action.payload.color)
        )
        if (existingIndex >= 0) {
          state.items[existingIndex] = action.payload
        } else {
          state.items.push(action.payload)
        }
        localStorage.setItem('cart', JSON.stringify(state.items))
      })
      .addCase(updateCartItem.fulfilled, (state, action) => {
        const item = state.items.find((item) => item.id === action.payload.cartItemId)
        if (item) {
          item.quantity = action.payload.quantity
          localStorage.setItem('cart', JSON.stringify(state.items))
        }
      })
      .addCase(removeCartItem.fulfilled, (state, action) => {
        state.items = state.items.filter((item) => item.id !== action.payload)
        localStorage.setItem('cart', JSON.stringify(state.items))
      })
      .addCase(clearCart.fulfilled, (state) => {
        state.items = []
        localStorage.removeItem('cart')
      })
  },
})

export const { setCartItems } = cartSlice.actions
export default cartSlice.reducer

