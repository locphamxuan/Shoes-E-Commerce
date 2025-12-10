using System.Security.Cryptography;
using System.Text;

namespace Shoes.API.Services;

public class VNPayService : IVNPayService
{
    private readonly IConfiguration _configuration;

    public VNPayService(IConfiguration configuration)
    {
        _configuration = configuration;
    }

    public string CreatePaymentUrl(int orderId, decimal amount, string returnUrl)
    {
        var vnpaySettings = _configuration.GetSection("VNPay");
        var tmnCode = vnpaySettings["TmnCode"] ?? "";
        var hashSecret = vnpaySettings["HashSecret"] ?? "";
        var vnpUrl = vnpaySettings["Url"] ?? "";

        if (string.IsNullOrEmpty(tmnCode) || tmnCode == "YOUR_TMN_CODE" || tmnCode == "YOUR_REAL_TMN_CODE" || tmnCode == "YOUR_ACTUAL_TMN_CODE")
        {
            throw new InvalidOperationException("VNPay TmnCode chưa được cấu hình. Vui lòng cập nhật trong appsettings.json");
        }

        if (string.IsNullOrEmpty(hashSecret) || hashSecret == "YOUR_HASH_SECRET" || hashSecret == "YOUR_REAL_HASH_SECRET" || hashSecret == "YOUR_ACTUAL_HASH_SECRET")
        {
            throw new InvalidOperationException("VNPay HashSecret chưa được cấu hình. Vui lòng cập nhật trong appsettings.json");
        }

        var vnpParams = new Dictionary<string, string>
        {
            { "vnp_Version", "2.1.0" },
            { "vnp_Command", "pay" },
            { "vnp_TmnCode", tmnCode },
            { "vnp_Amount", ((long)(amount * 100)).ToString() },
            { "vnp_CurrCode", "VND" },
            { "vnp_TxnRef", orderId.ToString() },
            { "vnp_OrderInfo", $"Order {orderId}" },
            { "vnp_OrderType", "other" },
            { "vnp_Locale", "vn" },
            { "vnp_ReturnUrl", returnUrl },
            { "vnp_IpAddr", "127.0.0.1" },
            { "vnp_CreateDate", DateTime.Now.ToString("yyyyMMddHHmmss") }
        };

        var queryString = string.Join("&", vnpParams
            .OrderBy(x => x.Key)
            .Select(x => $"{Uri.EscapeDataString(x.Key)}={Uri.EscapeDataString(x.Value)}"));

        var signData = queryString;
        var vnpSecureHash = HmacSHA512(hashSecret, signData);
        queryString += $"&vnp_SecureHash={vnpSecureHash}";

        return $"{vnpUrl}?{queryString}";
    }

    public bool ValidatePayment(string queryString, out Dictionary<string, string> parameters)
    {
        parameters = new Dictionary<string, string>();
        var vnpaySettings = _configuration.GetSection("VNPay");
        var hashSecret = vnpaySettings["HashSecret"] ?? "";

        var queryParams = queryString.Split('&');
        var vnpSecureHash = "";

        foreach (var param in queryParams)
        {
            var parts = param.Split('=');
            if (parts.Length == 2)
            {
                var key = Uri.UnescapeDataString(parts[0]);
                var value = Uri.UnescapeDataString(parts[1]);

                if (key == "vnp_SecureHash")
                {
                    vnpSecureHash = value;
                }
                else
                {
                    parameters[key] = value;
                }
            }
        }

        var signData = string.Join("&", parameters
            .OrderBy(x => x.Key)
            .Select(x => $"{Uri.EscapeDataString(x.Key)}={Uri.EscapeDataString(x.Value)}"));

        var calculatedHash = HmacSHA512(hashSecret, signData);

        return calculatedHash == vnpSecureHash;
    }

    public bool IsConfigured()
    {
        var vnpaySettings = _configuration.GetSection("VNPay");
        var tmnCode = vnpaySettings["TmnCode"] ?? "";
        var hashSecret = vnpaySettings["HashSecret"] ?? "";

        return !string.IsNullOrEmpty(tmnCode) 
            && tmnCode != "YOUR_ACTUAL_TMN_CODE" 
            && tmnCode != "YOUR_TMN_CODE"
            && tmnCode != "YOUR_REAL_TMN_CODE"
            && !string.IsNullOrEmpty(hashSecret) 
            && hashSecret != "YOUR_ACTUAL_HASH_SECRET" 
            && hashSecret != "YOUR_HASH_SECRET"
            && hashSecret != "YOUR_REAL_HASH_SECRET";
    }

    private string HmacSHA512(string key, string inputData)
    {
        var hash = new StringBuilder();
        var keyBytes = Encoding.UTF8.GetBytes(key);
        var inputBytes = Encoding.UTF8.GetBytes(inputData);
        using (var hmac = new HMACSHA512(keyBytes))
        {
            var hashValue = hmac.ComputeHash(inputBytes);
            foreach (var theByte in hashValue)
            {
                hash.Append(theByte.ToString("x2"));
            }
        }
        return hash.ToString();
    }
}

