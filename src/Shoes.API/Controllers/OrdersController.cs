using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Shoes.API.DTOs.Order;
using Shoes.API.Services;
using System.Security.Claims;

namespace Shoes.API.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class OrdersController : ControllerBase
{
    private readonly IOrderService _orderService;
    private readonly IVNPayService _vnPayService;
    private readonly IConfiguration _configuration;

    public OrdersController(IOrderService orderService, IVNPayService vnPayService, IConfiguration configuration)
    {
        _orderService = orderService;
        _vnPayService = vnPayService;
        _configuration = configuration;
    }

    [HttpPost]
    public async Task<IActionResult> CreateOrder([FromBody] CreateOrderDto createOrderDto)
    {
        try
        {
            var userId = int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)!.Value);
            var order = await _orderService.CreateOrderAsync(userId, createOrderDto);

            if (createOrderDto.PaymentMethod == "VNPay")
            {
                try
                {
                    var returnUrl = _configuration["VNPay:ReturnUrl"] ?? "http://localhost:3000/payment-result";
                    var paymentUrl = _vnPayService.CreatePaymentUrl(order.Id, order.TotalAmount, returnUrl);
                    return Ok(new { order, paymentUrl });
                }
                catch (InvalidOperationException ex)
                {
                    return BadRequest(new { 
                        message = ex.Message,
                        order,
                        error = "VNPay chưa được cấu hình. Vui lòng sử dụng phương thức thanh toán COD hoặc cấu hình VNPay trong appsettings.json"
                    });
                }
            }

            return Ok(order);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    [HttpGet]
    public async Task<IActionResult> GetMyOrders()
    {
        var userId = int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)!.Value);
        var orders = await _orderService.GetUserOrdersAsync(userId);
        return Ok(orders);
    }

    [HttpGet("{id}")]
    public async Task<IActionResult> GetOrder(int id)
    {
        var order = await _orderService.GetOrderByIdAsync(id);
        if (order == null)
        {
            return NotFound();
        }
        return Ok(order);
    }

    [HttpGet("all")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> GetAllOrders()
    {
        var orders = await _orderService.GetAllOrdersAsync();
        return Ok(orders);
    }

    [HttpPut("{id}/status")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> UpdateOrderStatus(int id, [FromBody] string status)
    {
        try
        {
            var order = await _orderService.UpdateOrderStatusAsync(id, status);
            return Ok(order);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    [HttpGet("vnpay-status")]
    [AllowAnonymous]
    public IActionResult GetVNPayStatus()
    {
        var isConfigured = _vnPayService.IsConfigured();
        return Ok(new { isConfigured });
    }

    [HttpPost("vnpay-callback")]
    [AllowAnonymous]
    public async Task<IActionResult> VNPayCallback([FromQuery] string vnp_ResponseCode, [FromQuery] string vnp_TxnRef)
    {
        var queryString = Request.QueryString.ToString();
        if (_vnPayService.ValidatePayment(queryString, out var parameters))
        {
            if (vnp_ResponseCode == "00")
            {
                var orderId = int.Parse(vnp_TxnRef);
                var order = await _orderService.GetOrderByIdAsync(orderId);
                if (order != null)
                {
                    // Khi thanh toán VNPay thành công, status = "Completed"
                    await _orderService.UpdateOrderStatusAsync(orderId, "Completed");
                    
                    // Lưu VNPay transaction ID nếu có
                    if (parameters.ContainsKey("vnp_TransactionNo"))
                    {
                        var transactionId = parameters["vnp_TransactionNo"];
                        // Có thể cần update VNPayTransactionId ở đây nếu cần
                    }
                    
                    return Redirect($"http://localhost:3000/payment-result?success=true&orderId={orderId}");
                }
            }
        }

        return Redirect("http://localhost:3000/payment-result?success=false");
    }
}

