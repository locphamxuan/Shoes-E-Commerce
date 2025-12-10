# Hướng dẫn đăng nhập Admin Dashboard

## Bước 1: Tạo tài khoản Admin

Nếu chưa có tài khoản admin, bạn cần tạo một tài khoản admin trước.

### Cách 1: Sử dụng API Endpoint (Khuyến nghị)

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

### Cách 2: Sử dụng SQL Script

Chạy file `src/Shoes.API/Data/SeedAdminUser.sql` trong SQL Server Management Studio.

### Cách 3: Đăng ký rồi cập nhật Role

1. Đăng ký một tài khoản mới qua `/api/auth/register`
2. Chạy SQL để cập nhật Role thành "Admin":

```sql
UPDATE Users 
SET Role = 'Admin' 
WHERE Email = 'your-email@example.com';
```

## Bước 2: Đăng nhập với tài khoản Admin

1. Mở trình duyệt và truy cập: `http://localhost:3000/login`
2. Nhập thông tin đăng nhập:
   - **Email**: `admin@shoes.com`
   - **Password**: `Admin123!`
3. Click "Sign In"
4. Sau khi đăng nhập thành công, bạn sẽ tự động được chuyển đến **Admin Dashboard** tại `/admin`

## Bước 3: Sử dụng Admin Dashboard

Sau khi đăng nhập, bạn có thể:

### Trang Admin Dashboard (`/admin`)
- Xem tổng quan: Tổng số đơn hàng, Doanh thu, Đơn hàng đang chờ, Đơn hàng hoàn thành
- Xem danh sách đơn hàng gần đây

### Quản lý Sản phẩm (`/admin/products`)
- Xem danh sách tất cả sản phẩm
- Thêm sản phẩm mới
- Chỉnh sửa sản phẩm
- Xóa sản phẩm

### Quản lý Đơn hàng (`/admin/orders`)
- Xem tất cả đơn hàng
- Cập nhật trạng thái đơn hàng (Pending, Processing, Completed, Cancelled)

### Quản lý Người dùng (`/admin/users`)
- Xem danh sách tất cả người dùng
- Xem thông tin chi tiết người dùng

## Lưu ý bảo mật:

⚠️ **QUAN TRỌNG**: 
- Sau khi tạo tài khoản admin, hãy đổi mật khẩu ngay lập tức!
- Không sử dụng mật khẩu mặc định trong môi trường Production
- Endpoint `create-admin` chỉ hoạt động trong môi trường Development

## Truy cập nhanh:

- **Admin Dashboard**: `http://localhost:3000/admin`
- **Quản lý Sản phẩm**: `http://localhost:3000/admin/products`
- **Quản lý Đơn hàng**: `http://localhost:3000/admin/orders`
- **Quản lý Người dùng**: `http://localhost:3000/admin/users`

## Thông tin đăng nhập mặc định:

- **Email**: `admin@shoes.com`
- **Password**: `Admin123!`
- **Role**: `Admin`

