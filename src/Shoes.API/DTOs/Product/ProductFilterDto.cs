namespace Shoes.API.DTOs.Product;

public class ProductFilterDto
{
    public string? BrandName { get; set; }
    public string? ShoeSize { get; set; }
    public decimal? MinPrice { get; set; }
    public decimal? MaxPrice { get; set; }
    public int? CategoryId { get; set; }
    public string? SearchTerm { get; set; }
    public int Page { get; set; } = 1;
    public int PageSize { get; set; } = 12;
}

