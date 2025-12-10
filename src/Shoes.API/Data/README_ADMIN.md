# Hướng dẫn tạo tài khoản Admin

## Tài khoản Admin mặc định

Dự án **KHÔNG** có tài khoản admin được tạo sẵn. Bạn cần tạo tài khoản admin theo một trong các cách sau:

## Cách 1: Sử dụng API Endpoint (Dễ nhất - Chỉ trong Development)

1. Đảm bảo backend đang chạy trong môi trường **Development**
2. Gọi API endpoint:

```bash
POST http://localhost:5000/api/auth/create-admin
```

Hoặc sử dụng Postman/Thunder Client:
- Method: `POST`
- URL: `http://localhost:5000/api/auth/create-admin`
- Body: Không cần (empty)

3. Response sẽ trả về:
```json
{
  "message": "Admin user created successfully",
  "email": "admin@shoes.com",
  "password": "Admin123!",
  "warning": "Please change the password after first login!"
}
```

**Lưu ý**: Endpoint này chỉ hoạt động trong môi trường Development!

## Cách 2: Sử dụng SQL Script

1. Mở **SQL Server Management Studio (SSMS)**
2. Kết nối với database: `(localdb)\mssqllocaldb` hoặc `localhost\SQLEXPRESS`
3. Chọn database `ShoesDB`
4. Mở file `Data/SeedAdminUser.sql`
5. **QUAN TRỌNG**: Trước khi chạy, bạn cần tạo BCrypt hash cho password "Admin123!"

### Tạo BCrypt Hash:

Tạo một file C# console app tạm thời:

```csharp
using BCrypt.Net;

var password = "Admin123!";
var hash = BCrypt.Net.BCrypt.HashPassword(password);
Console.WriteLine($"BCrypt Hash: {hash}");
```

Hoặc sử dụng online BCrypt generator: https://bcrypt-generator.com/

6. Thay thế hash trong file `SeedAdminUser.sql` với hash vừa tạo
7. Chạy script (F5 hoặc Execute)

## Cách 2: Tạo Admin qua API (Sau đó cập nhật Role)

1. Đăng ký một tài khoản mới qua API `/api/auth/register`
2. Sau đó, chạy SQL để cập nhật Role thành "Admin":

```sql
UPDATE Users 
SET Role = 'Admin' 
WHERE Email = 'your-email@example.com';
```

## Cách 3: Sử dụng SQL trực tiếp (Nếu đã có BCrypt hash)

Chạy lệnh SQL sau (thay `YOUR_BCRYPT_HASH` bằng hash thật):

```sql
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@shoes.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PhoneNumber, PasswordHash, Role, IsDeleted, CreatedAt)
    VALUES (
        'Admin',
        'User',
        'admin@shoes.com',
        '0123456789',
        'YOUR_BCRYPT_HASH', -- Thay bằng BCrypt hash cho "Admin123!"
        'Admin',
        0,
        GETUTCDATE()
    );
END
```

## Thông tin đăng nhập mặc định (sau khi tạo):

- **Email**: `admin@shoes.com`
- **Password**: `Admin123!`
- **Role**: `Admin`

## Lưu ý bảo mật:

⚠️ **QUAN TRỌNG**: Sau khi tạo tài khoản admin, hãy đổi mật khẩu ngay lập tức!

## Kiểm tra tài khoản Admin:

Sau khi đăng nhập, bạn sẽ có quyền truy cập:
- `/admin/dashboard` - Trang quản trị
- `/admin/products` - Quản lý sản phẩm
- `/admin/orders` - Quản lý đơn hàng
- `/admin/users` - Quản lý người dùng

