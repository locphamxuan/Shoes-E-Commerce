-- =============================================
-- Script kiểm tra và sửa tài khoản Admin
-- =============================================

USE ShoesDB;
GO

-- Kiểm tra tài khoản admin
SELECT 
    Id,
    Email,
    FirstName,
    LastName,
    Role,
    IsDeleted,
    CreatedAt
FROM Users
WHERE Email = 'admin@shoes.com';
GO

-- Nếu tài khoản tồn tại nhưng Role không đúng, sửa lại
UPDATE Users
SET Role = 'Admin',
    IsDeleted = 0
WHERE Email = 'admin@shoes.com';
GO

-- Kiểm tra lại sau khi sửa
SELECT 
    Id,
    Email,
    FirstName,
    LastName,
    Role,
    IsDeleted
FROM Users
WHERE Email = 'admin@shoes.com';
GO

-- Kiểm tra tất cả users có role Admin
SELECT 
    Id,
    Email,
    FirstName,
    LastName,
    Role,
    IsDeleted
FROM Users
WHERE Role = 'Admin';
GO

PRINT 'Kiểm tra hoàn tất!';
PRINT 'Nếu Role không phải "Admin", đã được sửa thành "Admin"';
GO

