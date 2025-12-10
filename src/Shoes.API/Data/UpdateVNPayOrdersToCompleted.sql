-- =============================================
-- Script cập nhật các đơn hàng VNPay đã thanh toán thành "Completed"
-- =============================================

USE ShoesDB;
GO

-- Kiểm tra các đơn hàng VNPay hiện tại
SELECT 
    Id,
    UserId,
    Status,
    PaymentMethod,
    TotalAmount,
    CreatedAt
FROM Orders
WHERE PaymentMethod = 'VNPay'
ORDER BY Id DESC;
GO

-- Cập nhật tất cả đơn hàng VNPay từ "Pending" hoặc "Processing" thành "Completed"
-- (Giả định rằng nếu đã có đơn hàng VNPay thì đã thanh toán xong)
UPDATE Orders
SET Status = 'Completed',
    UpdatedAt = GETUTCDATE()
WHERE PaymentMethod = 'VNPay' 
  AND Status IN ('Pending', 'Processing');
GO

-- Kiểm tra lại sau khi cập nhật
SELECT 
    Id,
    Status,
    PaymentMethod,
    TotalAmount,
    UpdatedAt
FROM Orders
WHERE PaymentMethod = 'VNPay'
ORDER BY Id DESC;
GO

PRINT 'Đã cập nhật tất cả đơn hàng VNPay thành "Completed"!';
GO

