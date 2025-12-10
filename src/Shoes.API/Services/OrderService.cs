using AutoMapper;
using Shoes.API.DTOs.Order;
using Shoes.API.Models;
using Shoes.API.Repositories;

namespace Shoes.API.Services;

public class OrderService : IOrderService
{
    private readonly IOrderRepository _orderRepository;
    private readonly ICartRepository _cartRepository;
    private readonly IProductRepository _productRepository;
    private readonly IMapper _mapper;

    public OrderService(
        IOrderRepository orderRepository,
        ICartRepository cartRepository,
        IProductRepository productRepository,
        IMapper mapper)
    {
        _orderRepository = orderRepository;
        _cartRepository = cartRepository;
        _productRepository = productRepository;
        _mapper = mapper;
    }

    public async Task<OrderDto> CreateOrderAsync(int userId, CreateOrderDto createOrderDto)
    {
        var cart = await _cartRepository.GetByUserIdAsync(userId);
        if (cart == null || !cart.CartItems.Any())
        {
            throw new Exception("Cart is empty");
        }

        var order = new Order
        {
            UserId = userId,
            PaymentMethod = createOrderDto.PaymentMethod,
            ShippingAddress = createOrderDto.ShippingAddress,
            PhoneNumber = createOrderDto.PhoneNumber,
            Status = "Pending"
        };

        decimal totalAmount = 0;
        foreach (var cartItem in cart.CartItems)
        {
            var product = await _productRepository.GetByIdAsync(cartItem.ProductId);
            if (product == null || product.Quantity < cartItem.Quantity)
            {
                throw new Exception($"Insufficient stock for {product?.ProductTitle ?? "product"}");
            }

            var orderItem = new OrderItem
            {
                ProductId = cartItem.ProductId,
                Quantity = cartItem.Quantity,
                Price = product.Price,
                Size = cartItem.Size,
                Color = cartItem.Color
            };

            totalAmount += orderItem.Price * orderItem.Quantity;
            product.Quantity -= cartItem.Quantity;
            await _productRepository.UpdateAsync(product);

            order.OrderItems.Add(orderItem);
        }

        order.TotalAmount = totalAmount;
        var created = await _orderRepository.CreateAsync(order);
        await _cartRepository.ClearCartAsync(cart.Id);

        return _mapper.Map<OrderDto>(created);
    }

    public async Task<List<OrderDto>> GetUserOrdersAsync(int userId)
    {
        var orders = await _orderRepository.GetByUserIdAsync(userId);
        return _mapper.Map<List<OrderDto>>(orders);
    }

    public async Task<List<OrderDto>> GetAllOrdersAsync()
    {
        var orders = await _orderRepository.GetAllAsync();
        return _mapper.Map<List<OrderDto>>(orders);
    }

    public async Task<OrderDto?> GetOrderByIdAsync(int id)
    {
        var order = await _orderRepository.GetByIdAsync(id);
        return order == null ? null : _mapper.Map<OrderDto>(order);
    }

    public async Task<OrderDto> UpdateOrderStatusAsync(int id, string status)
    {
        var order = await _orderRepository.GetByIdAsync(id);
        if (order == null)
        {
            throw new Exception("Order not found");
        }

        order.Status = status;
        order.UpdatedAt = DateTime.UtcNow;
        await _orderRepository.UpdateAsync(order);

        return _mapper.Map<OrderDto>(order);
    }
}

