namespace Shoes.API.Models;

public class Product
{
    public int Id { get; set; }
    public string ProductTitle { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public decimal Price { get; set; }
    public int Quantity { get; set; }
    public string BrandName { get; set; } = string.Empty;
    public string ShoeSize { get; set; } = string.Empty;
    public int CategoryId { get; set; }
    public string Images { get; set; } = string.Empty;
    public bool IsDeleted { get; set; } = false;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public Category Category { get; set; } = null!;
    public ICollection<CartItem> CartItems { get; set; } = new List<CartItem>();
    public ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();
}

