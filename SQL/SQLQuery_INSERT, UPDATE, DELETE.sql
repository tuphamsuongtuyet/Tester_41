-- Viết câu lệnh UPDATE để cập nhật Price với điều kiện: Các mặt hàng có Price <= 100000 thì tăng thêm 10%
UPDATE [dbo].[Products]
SET Price = Price * 1.1
WHERE Price <= 100000;
-- Kiểm tra Price sẽ được cập nhật
SELECT Id, Name, Price, Price * 1.1 AS NewPrice
FROM [dbo].[Products]
WHERE Price <= 100000;


-- Viết câu lệnh UPDATE để cập nhật Discount với điều kiện: Các mặt hàng có Discount <= 10% thì tăng thêm 5%
UPDATE [dbo].[Products]
SET Discount = Discount * 1.05
WHERE Discount <= 10;
-- Kiểm tra Discount sẽ được cập nhật
SELECT Id, Name, Discount, Discount + 5 AS NewDiscount
FROM [dbo].[Products]
WHERE Discount <= 10;

-- Viết câu lệnh XOÁ tất cả các mặt hàng có Stock là 0
DELETE FROM [dbo].[Products]
WHERE Stock = 0;
-- Kiểm tra các sản phẩm sẽ bị xóa
SELECT Id, Name, Stock
FROM [dbo].[Products]
WHERE Stock = 0;