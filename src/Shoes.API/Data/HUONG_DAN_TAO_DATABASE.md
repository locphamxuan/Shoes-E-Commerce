# Hướng dẫn Tạo và Xem Database ShoesDB

## Vấn đề: Không thấy database ShoesDB trong SQL Server Management Studio

Database `ShoesDB` chưa được tạo. Bạn có 2 cách để tạo:

---

## Cách 1: Tạo Database bằng Entity Framework Migrations (Khuyến nghị)

### Bước 1: Mở Terminal/PowerShell

1. Mở PowerShell hoặc Command Prompt
2. Di chuyển đến thư mục dự án:
```powershell
cd "D:\Báo cáo OJT\Shoes\src\Shoes.API"
```

### Bước 2: Chạy Migrations để tạo Database

```powershell
dotnet ef database update
```

Lệnh này sẽ:
- Tự động tạo database `ShoesDB` nếu chưa có
- Tạo tất cả các bảng (Users, Products, Categories, Orders, etc.)
- Áp dụng tất cả migrations

### Bước 3: Kiểm tra Database đã được tạo

1. Mở **SQL Server Management Studio (SSMS)**
2. Kết nối với server:
   - **LocalDB**: `(localdb)\mssqllocaldb` (mặc định)
   - Hoặc server bạn đang dùng
3. Refresh Object Explorer (nhấn F5)
4. Mở rộng node **Databases**
5. Bạn sẽ thấy database **ShoesDB**

---

## Cách 2: Tạo Database thủ công trong SQL Server Management Studio

### Bước 1: Kết nối với SQL Server

1. Mở **SQL Server Management Studio (SSMS)**
2. Trong hộp thoại "Connect to Server":
   - **Server name**: 
     - `(localdb)\mssqllocaldb` (nếu dùng LocalDB)
     - Hoặc `localhost\SQLEXPRESS` (nếu dùng SQL Express)
     - Hoặc server name của bạn (như `MSI` trong hình của bạn)
   - **Authentication**: Windows Authentication
3. Click **Connect**

### Bước 2: Tạo Database mới

1. Click chuột phải vào **Databases** trong Object Explorer
2. Chọn **New Database...**
3. Trong hộp thoại:
   - **Database name**: `ShoesDB`
   - Click **OK**

### Bước 3: Chạy Migrations để tạo Tables

Sau khi tạo database, quay lại PowerShell và chạy:
```powershell
cd "D:\Báo cáo OJT\Shoes\src\Shoes.API"
dotnet ef database update
```

---

## Cách 3: Tạo Database bằng SQL Script

### Bước 1: Tạo Database

1. Trong SSMS, click **New Query**
2. Chạy script sau:

```sql
-- Tạo database nếu chưa có
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ShoesDB')
BEGIN
    CREATE DATABASE ShoesDB;
    PRINT 'Database ShoesDB created successfully!';
END
ELSE
BEGIN
    PRINT 'Database ShoesDB already exists!';
END
```

3. Nhấn **F5** để chạy

### Bước 2: Chạy Migrations

Sau đó chạy migrations để tạo tables:
```powershell
cd "D:\Báo cáo OJT\Shoes\src\Shoes.API"
dotnet ef database update
```

---

## Kiểm tra Database đã được tạo

### Trong SQL Server Management Studio:

1. **Refresh Object Explorer** (nhấn F5 hoặc click chuột phải > Refresh)
2. Mở rộng **Databases**
3. Bạn sẽ thấy **ShoesDB**
4. Mở rộng **ShoesDB** > **Tables**
5. Bạn sẽ thấy các bảng:
   - `Users`
   - `Products`
   - `Categories`
   - `Carts`
   - `CartItems`
   - `Orders`
   - `OrderItems`
   - `RefreshTokens`

### Kiểm tra bằng Query:

```sql
-- Kiểm tra database có tồn tại không
SELECT name FROM sys.databases WHERE name = 'ShoesDB'

-- Kiểm tra các bảng trong database
USE ShoesDB
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE'
```

---

## Lưu ý quan trọng:

### 1. Connection String

Kiểm tra file `appsettings.json`:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=ShoesDB;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

- Nếu bạn dùng **LocalDB**: `(localdb)\mssqllocaldb` ✅
- Nếu bạn dùng **SQL Express**: Đổi thành `localhost\SQLEXPRESS`
- Nếu bạn dùng **SQL Server khác**: Đổi thành server name của bạn (ví dụ: `MSI`)

### 2. Nếu đổi Server Name

Nếu bạn muốn dùng SQL Server khác (không phải LocalDB):

1. Sửa `appsettings.json`:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=MSI;Database=ShoesDB;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

2. Tạo database trong SSMS (Cách 2 hoặc Cách 3)
3. Chạy migrations:
```powershell
dotnet ef database update
```

---

## Troubleshooting

### Lỗi: "Cannot open database 'ShoesDB' requested by the login"

**Nguyên nhân**: Database chưa được tạo hoặc connection string sai

**Giải pháp**:
1. Tạo database trước (Cách 2 hoặc Cách 3)
2. Sau đó chạy migrations

### Lỗi: "A network-related or instance-specific error occurred"

**Nguyên nhân**: Không kết nối được với SQL Server

**Giải pháp**:
1. Kiểm tra SQL Server đang chạy
2. Kiểm tra server name trong connection string
3. Thử kết nối bằng SSMS trước

### Lỗi: "dotnet ef: command not found"

**Nguyên nhân**: Entity Framework Tools chưa được cài đặt

**Giải pháp**:
```powershell
dotnet tool install --global dotnet-ef
```

---

## Sau khi tạo Database:

1. ✅ Database `ShoesDB` sẽ xuất hiện trong SSMS
2. ✅ Tất cả tables sẽ được tạo tự động
3. ✅ Bạn có thể seed dữ liệu (sản phẩm, admin user, etc.)

## Bước tiếp theo:

Sau khi database đã được tạo, bạn có thể:
1. Tạo tài khoản admin: `POST /api/auth/create-admin`
2. Seed dữ liệu sản phẩm: Chạy file `SeedDataWithPlaceholderImages.sql`
3. Kiểm tra database trong SSMS

