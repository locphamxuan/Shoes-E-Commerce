# Hướng dẫn cấu hình VNPay

## Lỗi "Không tìm thấy website" (Code 72)

Lỗi này xảy ra khi VNPay chưa được cấu hình đúng trong `appsettings.json`.

## Cách cấu hình VNPay:

### Bước 1: Đăng ký tài khoản VNPay Sandbox

1. Truy cập: https://sandbox.vnpayment.vn/
2. Đăng ký tài khoản test
3. Lấy thông tin:
   - **TmnCode**: Mã website của bạn
   - **HashSecret**: Mã bảo mật

### Bước 2: Cập nhật appsettings.json

Mở file `src/Shoes.API/appsettings.json` và cập nhật:

```json
{
  "VNPay": {
    "TmnCode": "YOUR_ACTUAL_TMN_CODE",
    "HashSecret": "YOUR_ACTUAL_HASH_SECRET",
    "Url": "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html",
    "ReturnUrl": "http://localhost:3000/payment-result"
  }
}
```

**Lưu ý:**
- Thay `YOUR_ACTUAL_TMN_CODE` bằng TmnCode thật từ VNPay
- Thay `YOUR_ACTUAL_HASH_SECRET` bằng HashSecret thật từ VNPay
- Đảm bảo `ReturnUrl` khớp với URL frontend của bạn

### Bước 3: Đăng ký ReturnUrl trong VNPay

1. Đăng nhập vào VNPay Sandbox
2. Vào phần cấu hình website
3. Thêm ReturnUrl: `http://localhost:3000/payment-result`

## Giải pháp tạm thời (Development):

Nếu chưa có tài khoản VNPay, bạn có thể:

1. **Sử dụng COD**: Chọn "Cash on Delivery" khi checkout
2. **Tắt VNPay**: Ẩn option VNPay trong frontend nếu chưa cấu hình

## Kiểm tra cấu hình:

Sau khi cập nhật, restart backend và thử lại thanh toán VNPay.

