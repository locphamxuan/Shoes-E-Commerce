using System.ComponentModel.DataAnnotations;

namespace Shoes.API.DTOs.Order;

public class CreateOrderDto
{
    [Required]
    public string PaymentMethod { get; set; } = "COD";

    [Required]
    public string ShippingAddress { get; set; } = string.Empty;

    [Required]
    public string PhoneNumber { get; set; } = string.Empty;
}

