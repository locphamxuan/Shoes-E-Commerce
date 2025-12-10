# Hướng dẫn Seed Dữ liệu Sản phẩm Giày

## Cách 1: Chạy SQL Script trong SQL Server Management Studio (SSMS)

1. Mở **SQL Server Management Studio (SSMS)**
2. Kết nối với database:
   - **LocalDB**: `(localdb)\mssqllocaldb`
   - **SQL Express**: `localhost\SQLEXPRESS`
3. Chọn database `ShoesDB`
4. Mở file `SeedDataWithPlaceholderImages.sql` (khuyến nghị - dùng ảnh từ Unsplash)
5. Chạy script (F5 hoặc Execute)

## Cách 2: Chạy SQL Script từ Command Line

### Với LocalDB:
```bash
sqlcmd -S "(localdb)\mssqllocaldb" -d ShoesDB -i "Data\SeedDataWithPlaceholderImages.sql"
```

### Với SQL Server Express:
```bash
sqlcmd -S "localhost\SQLEXPRESS" -d ShoesDB -i "Data\SeedDataWithPlaceholderImages.sql"
```

## Cách 3: Chạy từ PowerShell (trong thư mục Shoes.API)

```powershell
# Kết nối và chạy script
$connectionString = "Server=(localdb)\mssqllocaldb;Database=ShoesDB;Trusted_Connection=True;"
$scriptPath = "Data\SeedDataWithPlaceholderImages.sql"
$scriptContent = Get-Content $scriptPath -Raw

Invoke-Sqlcmd -ConnectionString $connectionString -Query $scriptContent
```

## Lưu ý:

- File `SeedData.sql`: Chứa URLs từ các website chính thức (có thể không load được)
- File `SeedDataWithPlaceholderImages.sql`: Dùng ảnh từ Unsplash (khuyến nghị)

## Sản phẩm sẽ được thêm:

- **Nike**: Air Max 97, Air Force 1, Air Max 270, Dunk Low, React Infinity Run
- **Adidas**: Ultraboost 22, Stan Smith, Superstar, NMD R1, Samba
- **Vans**: Old Skool, Authentic
- **Converse**: Chuck Taylor All Star, One Star

Tất cả sản phẩm có:
- Size: 36-45
- Nhiều ảnh (2-3 ảnh mỗi sản phẩm)
- Giá và mô tả chi tiết

