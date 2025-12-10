# Hướng dẫn Debug Đăng nhập Admin

Nếu bạn đăng nhập bằng tài khoản admin nhưng không vào được Dashboard, hãy làm theo các bước sau:

## Bước 1: Kiểm tra tài khoản Admin có tồn tại không

### Cách 1: Kiểm tra qua API

Gọi API để tạo admin (nếu chưa có):
```bash
POST http://localhost:5000/api/auth/create-admin
```

Nếu trả về "Admin user already exists", nghĩa là tài khoản đã tồn tại.

### Cách 2: Kiểm tra qua SQL

Chạy query sau trong SQL Server Management Studio:
```sql
SELECT Id, Email, FirstName, LastName, Role, IsDeleted 
FROM Users 
WHERE Email = 'admin@shoes.com'
```

Kiểm tra:
- ✅ Email phải là `admin@shoes.com`
- ✅ Role phải là `Admin` (không phải "User")
- ✅ IsDeleted phải là `0` (false)

Nếu Role không phải "Admin", cập nhật:
```sql
UPDATE Users 
SET Role = 'Admin' 
WHERE Email = 'admin@shoes.com'
```

## Bước 2: Kiểm tra Console trong Browser

1. Mở trình duyệt và nhấn `F12` để mở Developer Tools
2. Vào tab **Console**
3. Đăng nhập với tài khoản admin
4. Kiểm tra các log:
   - `Login successful, user:` - Xem user object
   - `User role:` - Phải là "Admin"
   - `ProtectedRoute - User:` - Xem user trong ProtectedRoute
   - `ProtectedRoute - Required Role:` - Phải là "Admin"
   - `ProtectedRoute - User Role:` - Phải là "Admin"

## Bước 3: Kiểm tra LocalStorage

1. Mở Developer Tools (F12)
2. Vào tab **Application** (Chrome) hoặc **Storage** (Firefox)
3. Chọn **Local Storage** > `http://localhost:3000`
4. Kiểm tra key `user`:
   - Click vào `user`
   - Xem giá trị JSON
   - Kiểm tra `role` phải là `"Admin"`

Nếu role không đúng, xóa localStorage và đăng nhập lại:
```javascript
localStorage.clear()
```

## Bước 4: Kiểm tra Network Request

1. Mở Developer Tools (F12)
2. Vào tab **Network**
3. Đăng nhập lại
4. Tìm request `login`
5. Click vào request và xem **Response**
6. Kiểm tra `user.role` trong response phải là `"Admin"`

## Bước 5: Kiểm tra Backend Response

Kiểm tra backend có trả về role đúng không:

1. Test API login trực tiếp:
```bash
POST http://localhost:5000/api/auth/login
Content-Type: application/json

{
  "email": "admin@shoes.com",
  "password": "Admin123!"
}
```

Response phải có:
```json
{
  "accessToken": "...",
  "refreshToken": "...",
  "user": {
    "id": 1,
    "email": "admin@shoes.com",
    "firstName": "Admin",
    "lastName": "User",
    "role": "Admin"
  }
}
```

**Quan trọng**: `user.role` phải là `"Admin"` (chữ A viết hoa)

## Bước 6: Kiểm tra ProtectedRoute

Nếu bạn thấy trang "Access Denied" với thông báo:
- Required role: **Admin**
- Your role: **User** (hoặc giá trị khác)

Nghĩa là role không khớp. Hãy:
1. Kiểm tra lại database (Bước 1)
2. Xóa localStorage và đăng nhập lại
3. Kiểm tra backend response (Bước 5)

## Các lỗi thường gặp:

### Lỗi 1: Role là "User" thay vì "Admin"
**Nguyên nhân**: Tài khoản chưa được cập nhật role thành Admin
**Giải pháp**: 
```sql
UPDATE Users SET Role = 'Admin' WHERE Email = 'admin@shoes.com'
```

### Lỗi 2: Tài khoản không tồn tại
**Nguyên nhân**: Chưa tạo tài khoản admin
**Giải pháp**: Gọi API `POST /api/auth/create-admin`

### Lỗi 3: Password không đúng
**Nguyên nhận**: Password hash không khớp
**Giải pháp**: Tạo lại tài khoản admin qua API endpoint

### Lỗi 4: IsDeleted = true
**Nguyên nhân**: Tài khoản đã bị xóa (soft delete)
**Giải pháp**:
```sql
UPDATE Users SET IsDeleted = 0 WHERE Email = 'admin@shoes.com'
```

## Test nhanh:

Chạy script SQL sau để kiểm tra và sửa tất cả vấn đề:

```sql
-- Kiểm tra admin user
SELECT * FROM Users WHERE Email = 'admin@shoes.com'

-- Nếu không có, tạo mới (cần BCrypt hash đúng)
-- Nếu có nhưng Role sai, sửa:
UPDATE Users 
SET Role = 'Admin', IsDeleted = 0
WHERE Email = 'admin@shoes.com'
```

## Liên hệ hỗ trợ:

Nếu vẫn không giải quyết được, hãy:
1. Copy toàn bộ log từ Console
2. Copy response từ Network tab
3. Kiểm tra lại database với query ở Bước 1

