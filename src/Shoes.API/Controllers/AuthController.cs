using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Shoes.API.DTOs.Auth;
using Shoes.API.Services;
using System.Security.Claims;
using Shoes.API.Repositories;
using Shoes.API.Models;
using BCrypt.Net;

namespace Shoes.API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    private readonly IAuthService _authService;
    private readonly IUserRepository _userRepository;
    private readonly IWebHostEnvironment _environment;

    public AuthController(IAuthService authService, IUserRepository userRepository, IWebHostEnvironment environment)
    {
        _authService = authService;
        _userRepository = userRepository;
        _environment = environment;
    }

    [HttpPost("register")]
    public async Task<IActionResult> Register([FromBody] RegisterDto registerDto)
    {
        try
        {
            var result = await _authService.RegisterAsync(registerDto);
            return Ok(result);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginDto loginDto)
    {
        try
        {
            var result = await _authService.LoginAsync(loginDto);
            return Ok(result);
        }
        catch (Exception ex)
        {
            return Unauthorized(new { message = ex.Message });
        }
    }

    [HttpPost("refresh-token")]
    public async Task<IActionResult> RefreshToken([FromBody] RefreshTokenDto refreshTokenDto)
    {
        try
        {
            var result = await _authService.RefreshTokenAsync(refreshTokenDto.RefreshToken);
            return Ok(result);
        }
        catch (Exception ex)
        {
            return Unauthorized(new { message = ex.Message });
        }
    }

    [HttpPost("revoke-token")]
    [Authorize]
    public async Task<IActionResult> RevokeToken([FromBody] RefreshTokenDto refreshTokenDto)
    {
        await _authService.RevokeTokenAsync(refreshTokenDto.RefreshToken);
        return Ok(new { message = "Token revoked" });
    }

    [HttpGet("me")]
    [Authorize]
    public IActionResult GetCurrentUser()
    {
        var userId = int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)!.Value);
        var email = User.FindFirst(ClaimTypes.Email)!.Value;
        var role = User.FindFirst(ClaimTypes.Role)!.Value;

        return Ok(new UserDto
        {
            Id = userId,
            Email = email,
            Role = role
        });
    }

    [HttpPost("create-admin")]
    public async Task<IActionResult> CreateAdmin()
    {
        // Chỉ cho phép trong môi trường Development
        if (!_environment.IsDevelopment())
        {
            return Forbid("This endpoint is only available in Development environment");
        }

        try
        {
            // Kiểm tra xem admin đã tồn tại chưa
            var existingAdmin = await _userRepository.GetByEmailAsync("admin@shoes.com");
            if (existingAdmin != null)
            {
                return BadRequest(new { message = "Admin user already exists" });
            }

            // Tạo admin user
            var adminUser = new User
            {
                Email = "admin@shoes.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("Admin123!"),
                FirstName = "Admin",
                LastName = "User",
                PhoneNumber = "0123456789",
                Role = "Admin",
                IsDeleted = false,
                CreatedAt = DateTime.UtcNow
            };

            await _userRepository.CreateAsync(adminUser);

            return Ok(new
            {
                message = "Admin user created successfully",
                email = "admin@shoes.com",
                password = "Admin123!",
                warning = "Please change the password after first login!"
            });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }
}

