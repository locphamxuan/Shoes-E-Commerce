using Shoes.API.DTOs.Cart;

namespace Shoes.API.Services;

public interface ICartService
{
    Task<List<CartItemDto>> GetCartItemsAsync(int userId);
    Task<CartItemDto> AddToCartAsync(int userId, AddToCartDto addToCartDto);
    Task UpdateCartItemAsync(int userId, int cartItemId, int quantity);
    Task RemoveCartItemAsync(int userId, int cartItemId);
    Task ClearCartAsync(int userId);
}

