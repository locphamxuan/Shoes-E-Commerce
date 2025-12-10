-- =============================================
-- Script tạo tất cả các bảng cho Database ShoesDB
-- =============================================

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
GO

USE ShoesDB;
GO

-- =============================================
-- 1. Bảng Categories (Danh mục sản phẩm)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Categories')
BEGIN
    CREATE TABLE Categories (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Name NVARCHAR(MAX) NOT NULL,
        Description NVARCHAR(MAX) NOT NULL
    );
    PRINT 'Table Categories created successfully!';
END
ELSE
BEGIN
    PRINT 'Table Categories already exists!';
END
GO

-- =============================================
-- 2. Bảng Users (Người dùng)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE Users (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(MAX) NOT NULL,
        LastName NVARCHAR(MAX) NOT NULL,
        Email NVARCHAR(450) NOT NULL,
        PhoneNumber NVARCHAR(MAX) NOT NULL,
        PasswordHash NVARCHAR(MAX) NOT NULL,
        Role NVARCHAR(MAX) NOT NULL DEFAULT 'User',
        IsDeleted BIT NOT NULL DEFAULT 0,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
    );
    
    -- Tạo unique index cho Email
    CREATE UNIQUE INDEX IX_Users_Email ON Users(Email);
    
    PRINT 'Table Users created successfully!';
END
ELSE
BEGIN
    PRINT 'Table Users already exists!';
END
GO

-- =============================================
-- 3. Bảng Products (Sản phẩm)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Products')
BEGIN
    CREATE TABLE Products (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        ProductTitle NVARCHAR(MAX) NOT NULL,
        Description NVARCHAR(MAX) NOT NULL,
        Price DECIMAL(18,2) NOT NULL,
        Quantity INT NOT NULL,
        BrandName NVARCHAR(MAX) NOT NULL,
        ShoeSize NVARCHAR(MAX) NOT NULL,
        CategoryId INT NOT NULL,
        Images NVARCHAR(MAX) NOT NULL,
        IsDeleted BIT NOT NULL DEFAULT 0,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        
        -- Foreign Key
        CONSTRAINT FK_Products_Categories_CategoryId 
            FOREIGN KEY (CategoryId) 
            REFERENCES Categories(Id) 
            ON DELETE NO ACTION
    );
    
    -- Tạo index cho CategoryId
    CREATE INDEX IX_Products_CategoryId ON Products(CategoryId);
    
    PRINT 'Table Products created successfully!';
END
ELSE
BEGIN
    PRINT 'Table Products already exists!';
END
GO

-- =============================================
-- 4. Bảng Carts (Giỏ hàng)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Carts')
BEGIN
    CREATE TABLE Carts (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        UserId INT NOT NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        
        -- Foreign Key
        CONSTRAINT FK_Carts_Users_UserId 
            FOREIGN KEY (UserId) 
            REFERENCES Users(Id) 
            ON DELETE CASCADE
    );
    
    -- Tạo index cho UserId
    CREATE INDEX IX_Carts_UserId ON Carts(UserId);
    
    PRINT 'Table Carts created successfully!';
END
ELSE
BEGIN
    PRINT 'Table Carts already exists!';
END
GO

-- =============================================
-- 5. Bảng CartItems (Chi tiết giỏ hàng)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'CartItems')
BEGIN
    CREATE TABLE CartItems (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        CartId INT NOT NULL,
        ProductId INT NOT NULL,
        Quantity INT NOT NULL,
        Size NVARCHAR(MAX) NOT NULL,
        Color NVARCHAR(MAX) NOT NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        
        -- Foreign Keys
        CONSTRAINT FK_CartItems_Carts_CartId 
            FOREIGN KEY (CartId) 
            REFERENCES Carts(Id) 
            ON DELETE CASCADE,
        CONSTRAINT FK_CartItems_Products_ProductId 
            FOREIGN KEY (ProductId) 
            REFERENCES Products(Id) 
            ON DELETE NO ACTION
    );
    
    -- Tạo indexes
    CREATE INDEX IX_CartItems_CartId ON CartItems(CartId);
    CREATE INDEX IX_CartItems_ProductId ON CartItems(ProductId);
    
    PRINT 'Table CartItems created successfully!';
END
ELSE
BEGIN
    PRINT 'Table CartItems already exists!';
END
GO

-- =============================================
-- 6. Bảng Orders (Đơn hàng)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Orders')
BEGIN
    CREATE TABLE Orders (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        UserId INT NOT NULL,
        Status NVARCHAR(MAX) NOT NULL DEFAULT 'Pending',
        PaymentMethod NVARCHAR(MAX) NOT NULL DEFAULT 'COD',
        TotalAmount DECIMAL(18,2) NOT NULL,
        ShippingAddress NVARCHAR(MAX) NOT NULL,
        PhoneNumber NVARCHAR(MAX) NOT NULL,
        VNPayTransactionId NVARCHAR(MAX) NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        UpdatedAt DATETIME2 NULL,
        
        -- Foreign Key
        CONSTRAINT FK_Orders_Users_UserId 
            FOREIGN KEY (UserId) 
            REFERENCES Users(Id) 
            ON DELETE NO ACTION
    );
    
    -- Tạo index cho UserId
    CREATE INDEX IX_Orders_UserId ON Orders(UserId);
    
    PRINT 'Table Orders created successfully!';
END
ELSE
BEGIN
    PRINT 'Table Orders already exists!';
END
GO

-- =============================================
-- 7. Bảng OrderItems (Chi tiết đơn hàng)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'OrderItems')
BEGIN
    CREATE TABLE OrderItems (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        OrderId INT NOT NULL,
        ProductId INT NOT NULL,
        Quantity INT NOT NULL,
        Price DECIMAL(18,2) NOT NULL,
        Size NVARCHAR(MAX) NOT NULL,
        Color NVARCHAR(MAX) NOT NULL,
        
        -- Foreign Keys
        CONSTRAINT FK_OrderItems_Orders_OrderId 
            FOREIGN KEY (OrderId) 
            REFERENCES Orders(Id) 
            ON DELETE CASCADE,
        CONSTRAINT FK_OrderItems_Products_ProductId 
            FOREIGN KEY (ProductId) 
            REFERENCES Products(Id) 
            ON DELETE NO ACTION
    );
    
    -- Tạo indexes
    CREATE INDEX IX_OrderItems_OrderId ON OrderItems(OrderId);
    CREATE INDEX IX_OrderItems_ProductId ON OrderItems(ProductId);
    
    PRINT 'Table OrderItems created successfully!';
END
ELSE
BEGIN
    PRINT 'Table OrderItems already exists!';
END
GO

-- =============================================
-- 8. Bảng RefreshTokens (Token làm mới)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'RefreshTokens')
BEGIN
    CREATE TABLE RefreshTokens (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Token NVARCHAR(MAX) NOT NULL,
        ExpiresAt DATETIME2 NOT NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
        IsRevoked BIT NOT NULL DEFAULT 0,
        UserId INT NOT NULL,
        
        -- Foreign Key
        CONSTRAINT FK_RefreshTokens_Users_UserId 
            FOREIGN KEY (UserId) 
            REFERENCES Users(Id) 
            ON DELETE CASCADE
    );
    
    -- Tạo index cho UserId
    CREATE INDEX IX_RefreshTokens_UserId ON RefreshTokens(UserId);
    
    PRINT 'Table RefreshTokens created successfully!';
END
ELSE
BEGIN
    PRINT 'Table RefreshTokens already exists!';
END
GO

-- =============================================
-- Hoàn thành
-- =============================================
PRINT '';
PRINT '========================================';
PRINT 'Tất cả các bảng đã được tạo thành công!';
PRINT '========================================';
PRINT '';
PRINT 'Danh sách các bảng:';
PRINT '1. Categories';
PRINT '2. Users';
PRINT '3. Products';
PRINT '4. Carts';
PRINT '5. CartItems';
PRINT '6. Orders';
PRINT '7. OrderItems';
PRINT '8. RefreshTokens';
PRINT '';

