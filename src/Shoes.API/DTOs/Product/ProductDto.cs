namespace Shoes.API.DTOs.Product;

public class ProductDto
{
    public int Id { get; set; }
    public string ProductTitle { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public decimal Price { get; set; }
    public int Quantity { get; set; }
    public string BrandName { get; set; } = string.Empty;
    public string ShoeSize { get; set; } = string.Empty;
    public int CategoryId { get; set; }
    public string CategoryName { get; set; } = string.Empty;
    public string Images { get; set; } = string.Empty;
    public DateTime CreatedAt { get; set; }
}

