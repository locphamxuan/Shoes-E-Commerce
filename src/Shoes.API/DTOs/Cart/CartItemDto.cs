using Shoes.API.DTOs.Product;

namespace Shoes.API.DTOs.Cart;

public class CartItemDto
{
    public int Id { get; set; }
    public ProductDto Product { get; set; } = null!;
    public int Quantity { get; set; }
    public string Size { get; set; } = string.Empty;
    public string Color { get; set; } = string.Empty;
}

