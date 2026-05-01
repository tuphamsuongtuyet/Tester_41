-- Hiển thị tất cả các mặt hàng có giảm giá <= 10%
SELECT * FROM [dbo].[Products] WHERE Discount <= 10;

-- Hiện thị tất cả các mặt hàng không có giảm giá
SELECT * FROM [dbo].[Products] WHERE Discount = 0;

-- Hiển thị tất cả các mặt hàng có số lượng tồn kho <= 5
SELECT * FROM [dbo].[Products] WHERE Stock <= 5;

-- Hiển thị tất cả các mặt hàng có Giá bán sau khi đã giảm giá <= 100.000
SELECT *, (Price - (Price * Discount / 100)) AS FinalPrice 
FROM [dbo].[Products] 
WHERE (Price - (Price * Discount / 100)) <= 100000;

-- Hiện thị tất cả các mặt hàng thuộc danh mục CPU, RAM
SELECT p.* 
FROM [dbo].[Products] p
INNER JOIN [dbo].[Categories] c ON p.CategoryId = c.Id
WHERE c.Name IN (N'CPU', N'RAM');

-- Hiển thị tất cả các khách hàng có địa chỉ ở Quận Hải Châu
SELECT * FROM [dbo].[Customers] 
WHERE Address LIKE N'%Quận Hải Châu%';

-- Hiển thị tất cả các khách hàng có địa chỉ ở Quận Hải Châu hoặc Quận Thanh Khê
SELECT * FROM [dbo].[Customers] 
WHERE Address LIKE N'%Quận Hải Châu%' 
   OR Address LIKE N'%Quận Thanh Khê%';

-- Hiển thị tất cả các khách hàng có năm sinh 1990.
SELECT * FROM [dbo].[Customers] 
WHERE YEAR(Birthday) = 1990;

-- Hiển thị tất cả các khách hàng có tuổi trên 60.
SELECT *, DATEDIFF(YEAR, Birthday, GETDATE()) AS Age 
FROM [dbo].[Customers] 
WHERE DATEDIFF(YEAR, Birthday, GETDATE()) > 60;

-- Hiển thị tất cả các khách hàng có tuổi từ 20 đến 30.
SELECT *, DATEDIFF(YEAR, Birthday, GETDATE()) AS Age 
FROM [dbo].[Customers] 
WHERE DATEDIFF(YEAR, Birthday, GETDATE()) BETWEEN 20 AND 30;

-- Hiển thị tất cả các khách hàng có sinh nhật là hôm nay. Gợi ý: dùng hàm GETDATE(), MONTH(), DAY()
SELECT * FROM [dbo].[Customers] 
WHERE MONTH(Birthday) = MONTH(GETDATE()) 
  AND DAY(Birthday) = DAY(GETDATE());

-- Hiển thị tất cả các đơn hàng có trạng thái là COMPLETED
SELECT * FROM [dbo].[Orders] WHERE Status = 'COMPLETED';

-- Hiển thị tất cả các đơn hàng có trạng thái là COMPLETED trong ngày hôm nay
SELECT * FROM [dbo].[Orders] 
WHERE Status = 'COMPLETED' 
  AND CAST(CreatedDate AS DATE) = CAST(GETDATE() AS DATE);

-- Hiển thị tất cả các đơn hàng chưa hoàn thành trong tháng này
SELECT * FROM [dbo].[Orders] 
WHERE Status IN ('WAITING', 'CANCELED')
  AND MONTH(CreatedDate) = MONTH(GETDATE())
  AND YEAR(CreatedDate) = YEAR(GETDATE());

-- Hiển thị tất cả các đơn hàng có trạng thái là CANCELED
SELECT * FROM [dbo].[Orders] WHERE Status = 'CANCELED';

-- Hiển thị tất cả các đơn hàng có trạng thái là CANCELED trong ngày hôm nay
SELECT * FROM [dbo].[Orders] 
WHERE Status = 'CANCELED' 
  AND CAST(CreatedDate AS DATE) = CAST(GETDATE() AS DATE);

-- Hiển thị tất cả các đơn hàng có trạng thái là COMPLETED trong tháng này
SELECT * FROM [dbo].[Orders] 
WHERE Status = 'COMPLETED'
  AND MONTH(CreatedDate) = MONTH(GETDATE())
  AND YEAR(CreatedDate) = YEAR(GETDATE());

-- Hiển thị tất cả các đơn hàng có trạng thái là COMPLETED trong tháng 1 năm 2021
SELECT * FROM [dbo].[Orders] 
WHERE Status = 'COMPLETED'
  AND MONTH(CreatedDate) = 1
  AND YEAR(CreatedDate) = 2021;

-- Hiển thị tất cả các đơn hàng có trạng thái là COMPLETED trong năm 2021
SELECT * FROM [dbo].[Orders] 
WHERE Status = 'COMPLETED'
  AND YEAR(CreatedDate) = 2021;

-- Hiển thị tất cả các đơn hàng có hình thức thanh toán là CASH
SELECT * FROM [dbo].[Orders] WHERE PaymentType = 'CASH';

-- Hiển thị tất cả các đơn hàng có hình thức thanh toán là CREADIT CARD
SELECT * FROM [dbo].[Orders] WHERE PaymentType = 'CREDIT CARD';

-- Hiển thị tất cả các đơn hàng có địa chỉ giao hàng là Hà Nội
SELECT * FROM [dbo].[Orders] 
WHERE ShippingCity = N'Hà Nội';

-- Hiển thị tất cả các nhân viên có sinh nhật là tháng này
SELECT * FROM [dbo].[Employees] 
WHERE MONTH(Birthday) = MONTH(GETDATE());

-- Hiển thị tất cả các nhà cung cấp có tên là: (SONY, SAMSUNG, TOSHIBA, APPLE)
SELECT * FROM [dbo].[Suppliers] 
WHERE Name IN (N'SONY', N'SAMSUNG', N'TOSHIBA', N'APPLE');

-- Hiển thị tất cả các nhà cung cấp không có tên là: (SAMSUNG, APPLE)
SELECT * FROM [dbo].[Suppliers] 
WHERE Name NOT IN (N'SAMSUNG', N'APPLE');

-- Hiển thị tất cả các nhà cung cấp có địa chỉ ở Quận Hải Châu và Quận Thanh Khê.
SELECT * FROM [dbo].[Suppliers] 
WHERE Address LIKE N'%Quận Hải Châu%' 
  AND Address LIKE N'%Quận Thanh Khê%';

-- Hiển thị tất cả các nhà cung cấp có địa chỉ ở Quận Hải Châu hoặc Quận Thanh Khê.
SELECT * FROM [dbo].[Suppliers] 
WHERE Address LIKE N'%Quận Hải Châu%' 
   OR Address LIKE N'%Quận Thanh Khê%';

-- Hiển thị tất cả các khách hàng có sinh nhật là ngày hôm nay.
SELECT * FROM [dbo].[Customers] 
WHERE MONTH(Birthday) = MONTH(GETDATE()) 
  AND DAY(Birthday) = DAY(GETDATE());

-- Hiển thị xem có bao nhiêu mức giảm giá khác nhau.
SELECT COUNT(DISTINCT Discount) AS DistinctDiscountCount 
FROM [dbo].[Products];

-- Hiển thị xem có bao nhiêu mức giảm giá khác nhau và số lượng mặt hàng có mức giảm giá đó.
SELECT Discount, COUNT(*) AS ProductCount 
FROM [dbo].[Products] 
GROUP BY Discount;

-- Hiển thị xem có bao nhiêu mức giảm giá khác nhau và số lượng mặt hàng có mức giảm giá đó, sắp xếp theo số lượng giảm giá giảm dần.
SELECT Discount, COUNT(*) AS ProductCount 
FROM [dbo].[Products] 
GROUP BY Discount 
ORDER BY Discount DESC;

-- Hiển thị xem có bao nhiêu mức giảm giá khác nhau và số lượng mặt hàng có mức giảm giá đó, sắp xếp theo số lượng giảm giá tăng dần, chỉ hiển thị các mức giảm giá có số lượng mặt hàng >= 5
SELECT Discount, COUNT(*) AS ProductCount 
FROM [dbo].[Products] 
GROUP BY Discount 
HAVING COUNT(*) >= 5
ORDER BY Discount ASC;

-- Hiển thị xem có bao nhiêu mức tuổi khác nhau của khách hàng và số lượng khách hàng có mức tuổi đó, sắp xếp theo số lượng khách hàng tăng dần.
SELECT DATEDIFF(YEAR, Birthday, GETDATE()) AS Age, COUNT(*) AS CustomerCount 
FROM [dbo].[Customers] 
WHERE Birthday IS NOT NULL
GROUP BY DATEDIFF(YEAR, Birthday, GETDATE())
ORDER BY CustomerCount ASC;

-- Hiển thị xem có bao nhiêu mức tuổi khác nhau của nhân viên và số lượng nhân viên có mức tuổi đó, sắp xếp theo số lượng nhân viên giảm dần.
SELECT DATEDIFF(YEAR, Birthday, GETDATE()) AS Age, COUNT(*) AS EmployeeCount 
FROM [dbo].[Employees] 
WHERE Birthday IS NOT NULL
GROUP BY DATEDIFF(YEAR, Birthday, GETDATE())
ORDER BY EmployeeCount DESC;

-- Hiển thị số lượng đơn hàng theo từng ngày khác nhau sắp xếp theo số lượng đơn hàng giảm dần.
SELECT CAST(CreatedDate AS DATE) AS OrderDate, COUNT(*) AS OrderCount 
FROM [dbo].[Orders] 
GROUP BY CAST(CreatedDate AS DATE)
ORDER BY OrderCount DESC;

-- Hiển thị số lượng đơn hàng theo từng tháng khác nhau sắp xếp theo số lượng đơn hàng giảm dần.
SELECT YEAR(CreatedDate) AS Year, MONTH(CreatedDate) AS Month, COUNT(*) AS OrderCount 
FROM [dbo].[Orders] 
GROUP BY YEAR(CreatedDate), MONTH(CreatedDate)
ORDER BY OrderCount DESC;

-- Hiển thị số lượng đơn hàng theo từng năm khác nhau sắp xếp theo số lượng đơn hàng giảm dần.
SELECT YEAR(CreatedDate) AS Year, COUNT(*) AS OrderCount 
FROM [dbo].[Orders] 
GROUP BY YEAR(CreatedDate)
ORDER BY OrderCount DESC;

-- Hiển thị số lượng đơn hàng theo từng năm khác nhau sắp xếp theo số lượng đơn hàng giảm dần, chỉ hiển thị các năm có số lượng đơn hàng >= 5.
SELECT YEAR(CreatedDate) AS Year, COUNT(*) AS OrderCount 
FROM [dbo].[Orders] 
GROUP BY YEAR(CreatedDate)
HAVING COUNT(*) >= 5
ORDER BY OrderCount DESC;
