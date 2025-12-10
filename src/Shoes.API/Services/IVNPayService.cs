namespace Shoes.API.Services;

public interface IVNPayService
{
    string CreatePaymentUrl(int orderId, decimal amount, string returnUrl);
    bool ValidatePayment(string queryString, out Dictionary<string, string> parameters);
    bool IsConfigured();
}

