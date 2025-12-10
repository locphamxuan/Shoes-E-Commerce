using Shoes.API.Models;

namespace Shoes.API.Repositories;

public interface ICartRepository
{
    Task<Cart?> GetByUserIdAsync(int userId);
    Task<Cart> GetOrCreateCartAsync(int userId);
    Task<CartItem?> GetCartItemAsync(int cartId, int productId, string size, string color);
    Task<CartItem> AddCartItemAsync(CartItem cartItem);
    Task UpdateCartItemAsync(CartItem cartItem);
    Task RemoveCartItemAsync(int cartItemId);
    Task ClearCartAsync(int cartId);
}

