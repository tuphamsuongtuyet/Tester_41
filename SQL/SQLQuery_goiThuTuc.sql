-- Hiển thị tất cả các mặt hàng có số lượng tồn kho trong khoảng @MinStock và @MaxStock, tên thủ tục là: usp_Products_GetByStock
CREATE PROCEDURE usp_Products_GetByStock
    @MinStock DECIMAL(18, 2),
    @MaxStock DECIMAL(18, 2)
AS
BEGIN
    SELECT Id, Name, Price, Discount, Stock, Description, CategoryId, SupplierId
    FROM [dbo].[Products]
    WHERE Stock BETWEEN @MinStock AND @MaxStock
    ORDER BY Stock ASC;
END
GO

-- Hiển thị tất cả các mặt hàng có Giá bán sau khi đã giảm giá <= @Total, tên thủ tục là: usp_Products_GetByTotal
CREATE PROCEDURE usp_Customers_GetByAddress
    @Address NVARCHAR(500)
AS
BEGIN
    SELECT Id, FirstName, LastName, PhoneNumber, Address, Birthday, Email
    FROM [dbo].[Customers]
    WHERE Address LIKE N'%' + @Address + N'%'
    ORDER BY FirstName, LastName;
END
GO

-- Hiển thị tất cả các khách hàng có địa chỉ ở @Address, tên thủ tục là: usp_Customers_GetByAddress
CREATE PROCEDURE usp_Customers_GetByYearOfBirth
    @YearOfBirth INT
AS
BEGIN
    SELECT Id, FirstName, LastName, PhoneNumber, Address, Birthday, Email
    FROM [dbo].[Customers]
    WHERE YEAR(Birthday) = @YearOfBirth
    ORDER BY Birthday;
END
GO

-- Hiển thị tất cả các khách hàng có tuổi từ @MinAge đến MaxAge, tên thủ tục là: usp_Customers_GetByAge
CREATE PROCEDURE usp_Customers_GetByAge
    @MinAge INT,
    @MaxAge INT
AS
BEGIN
    SELECT 
        Id, 
        FirstName, 
        LastName, 
        PhoneNumber, 
        Address, 
        Birthday, 
        Email,
        DATEDIFF(YEAR, Birthday, GETDATE()) AS Age
    FROM [dbo].[Customers]
    WHERE Birthday IS NOT NULL
      AND DATEDIFF(YEAR, Birthday, GETDATE()) BETWEEN @MinAge AND @MaxAge
    ORDER BY Age;
END
GO
-- Hiển thị tất cả các khách hàng có sinh nhật là @Month, @Day, tên thủ tục là: usp_Customers_GetByDateOfBirth
CREATE PROCEDURE usp_Customers_GetByDateOfBirth
    @Month INT,
    @Day INT
AS
BEGIN
    SELECT Id, FirstName, LastName, PhoneNumber, Address, Birthday, Email
    FROM [dbo].[Customers]
    WHERE MONTH(Birthday) = @Month 
      AND DAY(Birthday) = @Day
    ORDER BY FirstName, LastName;
END
GO

--Lấy sản phẩm có Stock từ 10 đến 100
EXEC usp_Products_GetByStock @MinStock = 10, @MaxStock = 100;

--Lấy khách hàng ở Quận Hải Châu
EXEC usp_Customers_GetByAddress @Address = N'Quận Hải Châu';

--Lấy khách hàng sinh năm 1990
EXEC usp_Customers_GetByYearOfBirth @YearOfBirth = 1990;
