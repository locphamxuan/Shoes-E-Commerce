using System.ComponentModel.DataAnnotations;

namespace Shoes.API.DTOs.Auth;

public class RefreshTokenDto
{
    [Required]
    public string RefreshToken { get; set; } = string.Empty;
}

