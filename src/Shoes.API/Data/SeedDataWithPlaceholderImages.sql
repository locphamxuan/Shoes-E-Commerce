-- Alternative version with placeholder images (if URLs above don't work)
-- Seed Categories
IF NOT EXISTS (SELECT 1 FROM Categories WHERE Name = 'Sneakers')
BEGIN
    INSERT INTO Categories (Name, Description) VALUES ('Sneakers', 'Casual and athletic sneakers');
END

IF NOT EXISTS (SELECT 1 FROM Categories WHERE Name = 'Running Shoes')
BEGIN
    INSERT INTO Categories (Name, Description) VALUES ('Running Shoes', 'Performance running footwear');
END

IF NOT EXISTS (SELECT 1 FROM Categories WHERE Name = 'Boots')
BEGIN
    INSERT INTO Categories (Name, Description) VALUES ('Boots', 'Durable boots for all occasions');
END

IF NOT EXISTS (SELECT 1 FROM Categories WHERE Name = 'Sandals')
BEGIN
    INSERT INTO Categories (Name, Description) VALUES ('Sandals', 'Comfortable sandals for summer');
END

DECLARE @SneakersCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Sneakers');
DECLARE @RunningCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Running Shoes');

-- Using placeholder images from placeholder services
-- Nike Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Nike Air Max 97')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Nike Air Max 97',
        'Iconic design with full-length Air cushioning. The Nike Air Max 97 delivers bold style and comfort.',
        159.99,
        50,
        'Nike',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Nike Air Force 1')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Nike Air Force 1',
        'The radiance lives on in the Nike Air Force 1, the basketball original that puts a fresh spin on what you know best.',
        99.99,
        75,
        'Nike',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1605348532760-6753d2aeb165?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Nike Air Max 270')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Nike Air Max 270',
        'The Nike Air Max 270 delivers visible cushioning under every step. The design draws inspiration from Air Max icons.',
        149.99,
        60,
        'Nike',
        '36,37,38,39,40,41,42,43,44,45',
        @RunningCategoryId,
        'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

-- Adidas Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Adidas Ultraboost 22')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Adidas Ultraboost 22',
        'The adidas Ultraboost 22 running shoes feature our most responsive cushioning ever for the ultimate energy return.',
        179.99,
        45,
        'Adidas',
        '36,37,38,39,40,41,42,43,44,45',
        @RunningCategoryId,
        'https://images.unsplash.com/photo-1544966503-7cc5ac882d5f?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Adidas Stan Smith')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Adidas Stan Smith',
        'The adidas Stan Smith is a timeless classic. Clean, simple and always in style.',
        79.99,
        80,
        'Adidas',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Adidas Superstar')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Adidas Superstar',
        'The adidas Superstar shoe debuted on the basketball court in 1970. Today it''s a streetwear icon.',
        89.99,
        70,
        'Adidas',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1605348532760-6753d2aeb165?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

-- Vans Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Vans Old Skool')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Vans Old Skool',
        'The Vans Old Skool is the classic skate shoe. Featuring the iconic side stripe and durable canvas upper.',
        64.99,
        55,
        'Vans',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Vans Authentic')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Vans Authentic',
        'The Vans Authentic is the original Vans shoe. Simple, timeless, and built for skateboarding.',
        54.99,
        65,
        'Vans',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1544966503-7cc5ac882d5f?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

-- Converse Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Converse Chuck Taylor All Star')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Converse Chuck Taylor All Star',
        'The Converse Chuck Taylor All Star is the original basketball shoe. A timeless classic that never goes out of style.',
        59.99,
        90,
        'Converse',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Converse One Star')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Converse One Star',
        'The Converse One Star features a single star logo and premium suede upper. A modern take on a classic design.',
        69.99,
        50,
        'Converse',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1605348532760-6753d2aeb165?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

-- More Nike Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Nike Dunk Low')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Nike Dunk Low',
        'The Nike Dunk Low brings back the classic basketball design. Built for the court but made for the streets.',
        109.99,
        40,
        'Nike',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1544966503-7cc5ac882d5f?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Nike React Infinity Run')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Nike React Infinity Run',
        'The Nike React Infinity Run helps reduce injury and keep you running. Designed for comfort and performance.',
        159.99,
        35,
        'Nike',
        '36,37,38,39,40,41,42,43,44,45',
        @RunningCategoryId,
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

-- More Adidas Products
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Adidas NMD R1')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Adidas NMD R1',
        'The adidas NMD R1 combines modern style with innovative cushioning. A streetwear essential.',
        129.99,
        30,
        'Adidas',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1605348532760-6753d2aeb165?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductTitle = 'Adidas Samba')
BEGIN
    INSERT INTO Products (ProductTitle, Description, Price, Quantity, BrandName, ShoeSize, CategoryId, Images, IsDeleted, CreatedAt)
    VALUES (
        'Adidas Samba',
        'The adidas Samba is a football-inspired classic. Timeless design meets modern comfort.',
        74.99,
        55,
        'Adidas',
        '36,37,38,39,40,41,42,43,44,45',
        @SneakersCategoryId,
        'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=800&h=800&fit=crop,https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&h=800&fit=crop',
        0,
        GETUTCDATE()
    );
END

PRINT 'Seed data with placeholder images completed successfully!';

