# Hướng dẫn sửa lỗi 403 Forbidden khi truy cập VNPay

## Nguyên nhân lỗi 403:

Lỗi **403 Forbidden** khi truy cập VNPay xảy ra vì:

1. ❌ **VNPay chưa được cấu hình đúng** - TmnCode và HashSecret vẫn là placeholder
2. ❌ **Truy cập trực tiếp URL VNPay** - Không thể truy cập trực tiếp, phải qua payment gateway
3. ❌ **ReturnUrl chưa được đăng ký** trong VNPay Sandbox
4. ❌ **TmnCode chưa được kích hoạt** trong VNPay

## Giải pháp:

### ⚠️ QUAN TRỌNG: Không thể truy cập trực tiếp VNPay URL

Bạn **KHÔNG THỂ** truy cập trực tiếp URL VNPay như:
- ❌ `https://sandbox.vnpayment.vn/paymentv2/vpcpay.html`
- ❌ `https://sandbox.vnpayment.vn/...`

VNPay chỉ chấp nhận request từ payment gateway với đầy đủ thông tin:
- TmnCode hợp lệ
- HashSecret đúng
- SecureHash được tính toán đúng
- ReturnUrl đã được đăng ký

---

## Cách 1: Cấu hình VNPay đúng cách (Để thanh toán thực sự)

### Bước 1: Đăng ký VNPay Sandbox

1. Truy cập: **https://sandbox.vnpayment.vn/**
2. Đăng ký/Đăng nhập tài khoản
3. Vào **"Quản lý website"** hoặc **"Cấu hình"**
4. Lấy:
   - **TmnCode** (Mã website)
   - **HashSecret** (Mã bảo mật)

### Bước 2: Đăng ký ReturnUrl

1. Trong VNPay Sandbox, vào **"Cấu hình website"**
2. Tìm **"URL trả về"** hoặc **"Return URL"**
3. Thêm: `http://localhost:3000/payment-result`
4. **Lưu** cấu hình

### Bước 3: Cập nhật appsettings.json

```json
{
  "VNPay": {
    "TmnCode": "MÃ_TMN_CODE_THẬT",
    "HashSecret": "MÃ_HASH_SECRET_THẬT",
    "Url": "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html",
    "ReturnUrl": "http://localhost:3000/payment-result"
  }
}
```

### Bước 4: Restart Backend

Sau khi cập nhật, **restart backend**.

---

## Cách 2: Sử dụng COD thay vì VNPay (Khuyến nghị cho Development)

Nếu chưa có tài khoản VNPay hoặc chỉ muốn test:

1. ✅ **Chọn "Cash on Delivery (COD)"** khi checkout
2. ✅ Đơn hàng sẽ được tạo thành công
3. ✅ Status sẽ là "Pending" (đúng cho COD)
4. ✅ Admin có thể cập nhật thành "Completed" sau

**Lưu ý:** COD là phương thức thanh toán hợp lệ và không cần cấu hình gì thêm.

---

## Cách 3: Test VNPay Flow (Mock - Nâng cao)

Nếu muốn test flow VNPay mà không cần cấu hình thật, có thể tạo mock endpoint, nhưng phức tạp hơn.

---

## Tóm tắt:

### ❌ Lỗi 403 = VNPay chưa được cấu hình đúng

### ✅ Giải pháp nhanh:
- **Dùng COD** để test ngay
- Hoặc **cấu hình VNPay thật** nếu muốn test thanh toán VNPay

### 📝 Lưu ý:
- Không thể truy cập trực tiếp VNPay URL
- Phải có TmnCode và HashSecret thật từ VNPay
- ReturnUrl phải được đăng ký trong VNPay

---

## Kiểm tra:

Sau khi cấu hình VNPay:

1. ✅ TmnCode không phải là placeholder
2. ✅ HashSecret không phải là placeholder  
3. ✅ ReturnUrl đã được đăng ký trong VNPay
4. ✅ Backend đã được restart

Sau đó thử tạo đơn hàng với VNPay từ trang Checkout (không truy cập trực tiếp URL).

