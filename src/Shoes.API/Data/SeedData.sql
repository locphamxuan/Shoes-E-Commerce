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

-- Seed Products with Images
DECLARE @SneakersCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Sneakers');
DECLARE @RunningCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Running Shoes');
DECLARE @BootsCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Boots');
DECLARE @SandalsCategoryId INT = (SELECT Id FROM Categories WHERE Name = 'Sandals');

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
        'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b7d9211c-26a7-4312-ac24-2010547c8b02/air-max-97-shoes-LJmK15.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c5c5e5e-4a3b-4c3d-9e8f-1a2b3c4d5e6f/air-max-97-shoes-LJmK15-side.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/7d8e9f0a-1b2c-3d4e-5f6a-7b8c9d0e1f2a/air-max-97-shoes-LJmK15-back.png',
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
        'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b7d9211c-26a7-4312-ac24-2010547c8b02/air-force-1-07-shoes-WrqWXb.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c5c5e5e-4a3b-4c3d-9e8f-1a2b3c4d5e6f/air-force-1-07-shoes-WrqWXb-side.png',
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
        'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b7d9211c-26a7-4312-ac24-2010547c8b02/air-max-270-shoes-KkLcGR.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c5c5e5e-4a3b-4c3d-9e8f-1a2b3c4d5e6f/air-max-270-shoes-KkLcGR-side.png',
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
        'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/2b9c8e8e4f8a4f8a9e8e4f8a4f8a9e8e/ultraboost-22-shoes.png,https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/3c0d9f9f5g9b5g9f9f5g9b5g9f9f5g/ultraboost-22-shoes-side.png',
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
        'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p/stan-smith-shoes.png,https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q/stan-smith-shoes-side.png',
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
        'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r/superstar-shoes.png,https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s/superstar-shoes-side.png',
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
        'https://images.vans.com/is/image/Vans/VN0A38G1Z5C-HERO?$PDP-FULL-IMAGE$,https://images.vans.com/is/image/Vans/VN0A38G1Z5C-ALT1?$PDP-FULL-IMAGE$,https://images.vans.com/is/image/Vans/VN0A38G1Z5C-ALT2?$PDP-FULL-IMAGE$',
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
        'https://images.vans.com/is/image/Vans/VN000EE3BLK-HERO?$PDP-FULL-IMAGE$,https://images.vans.com/is/image/Vans/VN000EE3BLK-ALT1?$PDP-FULL-IMAGE$',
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
        'https://www.converse.com/dw/image/v2/BDJB_PRD/on/demandware.static/-/Sites-cnv-master-catalog/default/dw0a6c8f3a/images/l_107/162050C_L_107X1.jpg,https://www.converse.com/dw/image/v2/BDJB_PRD/on/demandware.static/-/Sites-cnv-master-catalog/default/dw1b7d9e4f/images/l_107/162050C_L_107X2.jpg,https://www.converse.com/dw/image/v2/BDJB_PRD/on/demandware.static/-/Sites-cnv-master-catalog/default/dw2c8e0f5g/images/l_107/162050C_L_107X3.jpg',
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
        'https://www.converse.com/dw/image/v2/BDJB_PRD/on/demandware.static/-/Sites-cnv-master-catalog/default/dw3d9f0g1h/images/l_107/168050C_L_107X1.jpg,https://www.converse.com/dw/image/v2/BDJB_PRD/on/demandware.static/-/Sites-cnv-master-catalog/default/dw4e0g1h2i/images/l_107/168050C_L_107X2.jpg',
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
        'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b7d9211c-26a7-4312-ac24-2010547c8b02/dunk-low-shoes-1v1wjq.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c5c5e5e-4a3b-4c3d-9e8f-1a2b3c4d5e6f/dunk-low-shoes-1v1wjq-side.png',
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
        'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b7d9211c-26a7-4312-ac24-2010547c8b02/react-infinity-run-flyknit-3-running-shoes-4q1k7c.png,https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c5c5e5e-4a3b-4c3d-9e8f-1a2b3c4d5e6f/react-infinity-run-flyknit-3-running-shoes-4q1k7c-side.png',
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
        'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s0t/nmd-r1-shoes.png,https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/6f7g8h9i0j1k2l3m4n5o6p7q8r9s0t1u/nmd-r1-shoes-side.png',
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
        'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/7g8h9i0j1k2l3m4n5o6p7q8r9s0t1u2v/samba-shoes.png,https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/8h9i0j1k2l3m4n5o6p7q8r9s0t1u2v3w/samba-shoes-side.png',
        0,
        GETUTCDATE()
    );
END

PRINT 'Seed data completed successfully!';

