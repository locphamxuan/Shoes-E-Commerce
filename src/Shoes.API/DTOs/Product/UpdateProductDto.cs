using System.ComponentModel.DataAnnotations;

namespace Shoes.API.DTOs.Product;

public class UpdateProductDto
{
    [Required]
    public string ProductTitle { get; set; } = string.Empty;

    [Required]
    public string Description { get; set; } = string.Empty;

    [Required]
    [Range(0.01, double.MaxValue)]
    public decimal Price { get; set; }

    [Required]
    [Range(0, int.MaxValue)]
    public int Quantity { get; set; }

    [Required]
    public string BrandName { get; set; } = string.Empty;

    [Required]
    public string ShoeSize { get; set; } = string.Empty;

    [Required]
    public int CategoryId { get; set; }

    [Required]
    public string Images { get; set; } = string.Empty;
}

