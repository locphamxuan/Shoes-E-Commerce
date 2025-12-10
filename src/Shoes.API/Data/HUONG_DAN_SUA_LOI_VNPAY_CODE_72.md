# Hướng dẫn sửa lỗi VNPay "Không tìm thấy website" (Code 72)

## Nguyên nhân lỗi:

Lỗi **Code 72 - "Không tìm thấy website"** xảy ra khi:
1. ❌ **TmnCode** chưa được cấu hình hoặc không đúng
2. ❌ **HashSecret** chưa được cấu hình hoặc không đúng  
3. ❌ **ReturnUrl** chưa được đăng ký trong VNPay Sandbox
4. ❌ TmnCode chưa được kích hoạt trong VNPay

## Giải pháp:

### Cách 1: Cấu hình VNPay thật (Khuyến nghị cho Production)

#### Bước 1: Đăng ký tài khoản VNPay Sandbox

1. Truy cập: **https://sandbox.vnpayment.vn/**
2. Click **"Đăng ký"** hoặc **"Đăng nhập"**
3. Đăng ký tài khoản test (miễn phí)
4. Sau khi đăng nhập, vào **"Quản lý website"** hoặc **"Cấu hình"**
5. Lấy thông tin:
   - **TmnCode** (Mã website) - Ví dụ: `2QXUI4J4`
   - **HashSecret** (Mã bảo mật) - Ví dụ: `RAOCTRKMRBODHZQKXQKXQKXQKXQKXQK`

#### Bước 2: Đăng ký ReturnUrl trong VNPay

1. Trong VNPay Sandbox, vào **"Cấu hình website"**
2. Tìm phần **"URL trả về"** hoặc **"Return URL"**
3. Thêm URL: `http://localhost:3000/payment-result`
4. Lưu cấu hình

#### Bước 3: Cập nhật appsettings.json

Mở file `src/Shoes.API/appsettings.json` và cập nhật:

```json
{
  "VNPay": {
    "TmnCode": "2QXUI4J4",  // Thay bằng TmnCode thật của bạn
    "HashSecret": "RAOCTRKMRBODHZQKXQKXQKXQKXQKXQK",  // Thay bằng HashSecret thật
    "Url": "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html",
    "ReturnUrl": "http://localhost:3000/payment-result"
  }
}
```

#### Bước 4: Restart Backend

Sau khi cập nhật, **restart backend** để áp dụng thay đổi.

---

### Cách 2: Sử dụng COD thay vì VNPay (Tạm thời)

Nếu chưa có tài khoản VNPay hoặc chỉ muốn test, bạn có thể:

1. **Chọn COD** khi checkout
2. Đơn hàng sẽ được tạo với status "Pending"
3. Admin có thể cập nhật status thành "Completed" sau

---

### Cách 3: Mock VNPay cho Development (Nâng cao)

Nếu muốn test flow VNPay mà không cần cấu hình thật, có thể tạo mock endpoint, nhưng cách này phức tạp hơn.

---

## Kiểm tra cấu hình:

Sau khi cấu hình, kiểm tra:

1. **Kiểm tra appsettings.json:**
   - TmnCode không phải là `YOUR_ACTUAL_TMN_CODE` hoặc `YOUR_REAL_TMN_CODE`
   - HashSecret không phải là `YOUR_ACTUAL_HASH_SECRET` hoặc `YOUR_REAL_HASH_SECRET`

2. **Kiểm tra VNPay Sandbox:**
   - ReturnUrl đã được đăng ký
   - TmnCode đã được kích hoạt

3. **Test lại:**
   - Tạo đơn hàng mới với VNPay
   - Nếu vẫn lỗi, kiểm tra lại TmnCode và HashSecret

---

## Lưu ý quan trọng:

⚠️ **TmnCode và HashSecret phải khớp với thông tin trong VNPay Sandbox**

⚠️ **ReturnUrl phải được đăng ký trong VNPay trước khi sử dụng**

⚠️ **Sau khi cập nhật appsettings.json, phải restart backend**

---

## Troubleshooting:

### Vẫn lỗi Code 72 sau khi cấu hình:

1. Kiểm tra TmnCode có đúng không
2. Kiểm tra HashSecret có đúng không
3. Kiểm tra ReturnUrl đã được đăng ký trong VNPay chưa
4. Kiểm tra TmnCode đã được kích hoạt trong VNPay chưa
5. Thử đăng xuất và đăng nhập lại VNPay Sandbox

### Lỗi khác:

- **Code 97**: HashSecret không đúng
- **Code 99**: Lỗi khác từ VNPay
- Xem thêm tại: https://sandbox.vnpayment.vn/apis/docs/

