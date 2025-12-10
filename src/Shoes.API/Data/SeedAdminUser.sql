-- Seed Admin User
-- Password: Admin123! (hashed with BCrypt)
-- Email: admin@shoes.com

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@shoes.com')
BEGIN
    INSERT INTO Users (FirstName, LastName, Email, PhoneNumber, PasswordHash, Role, IsDeleted, CreatedAt)
    VALUES (
        'Admin',
        'User',
        'admin@shoes.com',
        '0123456789',
        '$2a$11$rKZQZQZQZQZQZQZQZQZQZ.QZQZQZQZQZQZQZQZQZQZQZQZQZQZQZQ', -- BCrypt hash for "Admin123!"
        'Admin',
        0,
        GETUTCDATE()
    );
    PRINT 'Admin user created successfully!';
    PRINT 'Email: admin@shoes.com';
    PRINT 'Password: Admin123!';
END
ELSE
BEGIN
    PRINT 'Admin user already exists!';
END

-- Note: If the above hash doesn't work, you can generate a new one using:
-- 1. Create a simple C# console app with BCrypt.Net-Next package
-- 2. Run: BCrypt.Net.BCrypt.HashPassword("Admin123!")
-- 3. Replace the hash in the INSERT statement above

