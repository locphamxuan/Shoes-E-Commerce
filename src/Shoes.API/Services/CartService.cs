using AutoMapper;
using Shoes.API.DTOs.Cart;
using Shoes.API.Models;
using Shoes.API.Repositories;

namespace Shoes.API.Services;

public class CartService : ICartService
{
    private readonly ICartRepository _cartRepository;
    private readonly IProductRepository _productRepository;
    private readonly IMapper _mapper;

    public CartService(ICartRepository cartRepository, IProductRepository productRepository, IMapper mapper)
    {
        _cartRepository = cartRepository;
        _productRepository = productRepository;
        _mapper = mapper;
    }

    public async Task<List<CartItemDto>> GetCartItemsAsync(int userId)
    {
        var cart = await _cartRepository.GetByUserIdAsync(userId);
        if (cart == null)
        {
            return new List<CartItemDto>();
        }

        return _mapper.Map<List<CartItemDto>>(cart.CartItems);
    }

    public async Task<CartItemDto> AddToCartAsync(int userId, AddToCartDto addToCartDto)
    {
        var product = await _productRepository.GetByIdAsync(addToCartDto.ProductId);
        if (product == null)
        {
            throw new Exception("Product not found");
        }

        if (product.Quantity < addToCartDto.Quantity)
        {
            throw new Exception("Insufficient stock");
        }

        var cart = await _cartRepository.GetOrCreateCartAsync(userId);
        var existingItem = await _cartRepository.GetCartItemAsync(cart.Id, addToCartDto.ProductId, addToCartDto.Size, addToCartDto.Color);

        if (existingItem != null)
        {
            existingItem.Quantity += addToCartDto.Quantity;
            await _cartRepository.UpdateCartItemAsync(existingItem);
            return _mapper.Map<CartItemDto>(existingItem);
        }

        var cartItem = new CartItem
        {
            CartId = cart.Id,
            ProductId = addToCartDto.ProductId,
            Quantity = addToCartDto.Quantity,
            Size = addToCartDto.Size,
            Color = addToCartDto.Color
        };

        var created = await _cartRepository.AddCartItemAsync(cartItem);
        return _mapper.Map<CartItemDto>(created);
    }

    public async Task UpdateCartItemAsync(int userId, int cartItemId, int quantity)
    {
        var cart = await _cartRepository.GetByUserIdAsync(userId);
        if (cart == null)
        {
            throw new Exception("Cart not found");
        }

        var cartItem = cart.CartItems.FirstOrDefault(ci => ci.Id == cartItemId);
        if (cartItem == null)
        {
            throw new Exception("Cart item not found");
        }

        if (quantity <= 0)
        {
            await _cartRepository.RemoveCartItemAsync(cartItemId);
            return;
        }

        if (cartItem.Product.Quantity < quantity)
        {
            throw new Exception("Insufficient stock");
        }

        cartItem.Quantity = quantity;
        await _cartRepository.UpdateCartItemAsync(cartItem);
    }

    public async Task RemoveCartItemAsync(int userId, int cartItemId)
    {
        var cart = await _cartRepository.GetByUserIdAsync(userId);
        if (cart == null)
        {
            throw new Exception("Cart not found");
        }

        if (!cart.CartItems.Any(ci => ci.Id == cartItemId))
        {
            throw new Exception("Cart item not found");
        }

        await _cartRepository.RemoveCartItemAsync(cartItemId);
    }

    public async Task ClearCartAsync(int userId)
    {
        var cart = await _cartRepository.GetByUserIdAsync(userId);
        if (cart != null)
        {
            await _cartRepository.ClearCartAsync(cart.Id);
        }
    }
}

