-- 1. Categories
INSERT INTO [dbo].[Categories] ([Name], [Description])
VALUES 
(N'Điện thoại', N'Các loại điện thoại thông minh'),
(N'Laptop', N'Máy tính xách tay các thương hiệu'),
(N'Tai nghe', N'Tai nghe có dây và không dây'),
(N'Phụ kiện', N'Sạc, cáp, ốp lưng, cường lực'),
(N'Tablet', N'Máy tính bảng các loại');

-- 3. Customers
INSERT INTO [dbo].[Customers] ([FirstName], [LastName], [PhoneNumber], [Address], [Birthday], [Email])
VALUES 
(N'Nguyễn', N'Văn An', '0901234567', N'123 Lê Lợi, Quận 1, TP.HCM', '1990-05-15', 'an.nguyen@email.com'),
(N'Trần', N'Thị Bình', '0912345678', N'45 Nguyễn Huệ, Quận Hải Châu, Đà Nẵng', '1988-12-20', 'binh.tran@email.com'),
(N'Lê', N'Văn Cường', '0923456789', N'78 Trần Hưng Đạo, Quận Hoàn Kiếm, Hà Nội', '1995-03-10', 'cuong.le@email.com'),
(N'Phạm', N'Thị Dung', '0934567890', N'12 Lý Tự Trọng, Nha Trang', '2000-07-25', 'dung.pham@email.com'),
(N'Hoàng', N'Văn Em', '0945678901', N'67 Hùng Vương, Hải Phòng', '1985-11-30', 'em.hoang@email.com'),
(N'Vũ', N'Thị Phương', '0956789012', N'99 Lê Đại Hành, Cần Thơ', '1992-09-05', 'phuong.vu@email.com'),
(N'Đặng', N'Văn Giang', '0967890123', N'34 Nguyễn Trãi, Bình Dương', '1998-02-18', 'giang.dang@email.com');

-- 4. Employees
INSERT INTO [dbo].[Employees] ([FirstName], [LastName], [PhoneNumber], [Address], [Birthday], [Email])
VALUES 
(N'Trần', N'Quốc Bảo', '0978901234', N'15 Lê Duẩn, Quận 1, TP.HCM', '1990-08-22', 'bao.tran@company.com'),
(N'Lê', N'Hoàng Yến', '0989012345', N'28 Nguyễn Chí Thanh, Đà Nẵng', '1992-03-15', 'yen.le@company.com'),
(N'Phan', N'Thanh Tùng', '0990123456', N'42 Phạm Ngọc Thạch, Hà Nội', '1988-11-10', 'tung.phan@company.com'),
(N'Ngô', N'Thị Hà', '0901123456', N'7 Võ Văn Tần, Nha Trang', '1995-06-28', 'ha.ngo@company.com'),
(N'Đỗ', N'Minh Hiếu', '0902234567', N'55 Hải Phòng, Đà Lạt', '1993-09-12', 'hieu.do@company.com'),
(N'Bùi', N'Thu Trang', '0903345678', N'88 Lê Hồng Phong, Cần Thơ', '1991-12-05', 'trang.bui@company.com');

-- 5. Products
INSERT INTO [dbo].[Products] ([Name], [Price], [Discount], [Stock], [Description], [CategoryId], [SupplierId])
VALUES 
(N'iPhone 15 Pro Max', 29900000, 5, 50, N'Điện thoại Apple flagship', 1, 1),
(N'Samsung Galaxy S24 Ultra', 28900000, 7, 45, N'Điện thoại Samsung cao cấp', 1, 2),
(N'MacBook Air M3', 27900000, 0, 30, N'Laptop Apple với chip M3', 2, 1),
(N'Dell XPS 15', 32900000, 10, 25, N'Laptop cao cấp dành cho đồ họa', 2, 4),
(N'Xiaomi Redmi Note 13', 5990000, 15, 100, N'Điện thoại tầm trung', 1, 3),
(N'Sony WH-1000XM5', 7990000, 8, 60, N'Tai nghe chống ồn cao cấp', 3, 5),
(N'AirPods Pro 2', 5990000, 5, 80, N'Tai nghe không dây Apple', 3, 1),
(N'Samsung Tab S9', 19900000, 3, 35, N'Máy tính bảng Samsung', 5, 2);

-- 6. Orders
INSERT INTO [dbo].[Orders] ([CreatedDate], [ShippedDate], [Status], [Description], [ShippingAddress], [ShippingCity], [PaymentType], [CustomerId], [EmployeeId])
VALUES 
('2024-01-15 09:30:00', '2024-01-17 14:00:00', 'COMPLETED', N'Đơn hàng giao thành công', N'123 Lê Lợi, Quận 1', N'TP.HCM', 'CASH', 1, 1),
('2024-02-10 10:15:00', '2024-02-12 16:30:00', 'COMPLETED', N'Khách hài lòng', N'45 Nguyễn Huệ', N'Đà Nẵng', 'CREDIT CARD', 2, 2),
('2024-03-05 14:20:00', NULL, 'WAITING', N'Đang chờ xử lý', N'78 Trần Hưng Đạo', N'Hà Nội', 'CASH', 3, 3),
('2024-04-12 08:45:00', '2024-04-13 11:20:00', 'COMPLETED', N'Giao hàng sớm', N'12 Lý Tự Trọng', N'Nha Trang', 'CREDIT CARD', 4, 4),
('2024-05-20 16:00:00', NULL, 'CANCELED', N'Khách hủy đơn', N'67 Hùng Vương', N'Hải Phòng', 'CASH', 5, 5),
('2024-06-18 11:30:00', '2024-06-20 09:45:00', 'COMPLETED', N'Giao thành công', N'99 Lê Đại Hành', N'Cần Thơ', 'CREDIT CARD', 6, 6);

-- 7. OrderDetails
INSERT INTO [dbo].[OrderDetails] ([OrderId], [ProductId], [Quantity], [Price], [Discount])
VALUES 
(1, 1, 1, 29900000, 5),
(1, 7, 2, 5990000, 5),
(2, 2, 1, 28900000, 7),
(2, 6, 1, 7990000, 8),
(3, 3, 1, 27900000, 0),
(3, 5, 2, 5990000, 15),
(4, 4, 1, 32900000, 10),
(5, 8, 1, 19900000, 3),
(6, 1, 2, 29900000, 5),
(6, 2, 1, 28900000, 7);

-- Xem các Category đã có
SELECT * FROM [dbo].[Categories];

-- Kiểm tra Suppliers
SELECT Id, Name FROM [dbo].[Suppliers];

-- Xem danh sách Customers để lấy đúng Id
SELECT Id, FirstName, LastName, PhoneNumber, Email FROM [dbo].[Customers];

-- Xem danh sách Employees để lấy đúng Id
SELECT Id, FirstName, LastName, PhoneNumber, Email FROM [dbo].[Employees];

-- INSERT Products sử dụng Id có sẵn từ Categories và Suppliers
INSERT INTO [dbo].[Products] ([Name], [Price], [Discount], [Stock], [Description], [CategoryId], [SupplierId])
VALUES 
(N'iPhone 15 Pro Max', 29900000, 5, 50, N'Điện thoại Apple flagship', 5050, 1011),
(N'Samsung Galaxy S24 Ultra', 28900000, 7, 45, N'Điện thoại Samsung cao cấp', 5050, 1012),
(N'MacBook Air M3', 27900000, 0, 30, N'Laptop Apple với chip M3', 5051, 1011),
(N'Dell XPS 15', 32900000, 10, 25, N'Laptop cao cấp dành cho đồ họa', 5051, 1014),
(N'Xiaomi Redmi Note 13', 5990000, 15, 100, N'Điện thoại tầm trung', 5050, 1013),
(N'Sony WH-1000XM5', 7990000, 8, 60, N'Tai nghe chống ồn cao cấp', 5052, 1015),
(N'AirPods Pro 2', 5990000, 5, 80, N'Tai nghe không dây Apple', 5052, 1011),
(N'Samsung Tab S9', 19900000, 3, 35, N'Máy tính bảng Samsung', 5054, 1012);

-- INSERT Orders sử dụng CustomerId và EmployeeId có sẵn
INSERT INTO [dbo].[Orders] ([CreatedDate], [ShippedDate], [Status], [Description], [ShippingAddress], [ShippingCity], [PaymentType], [CustomerId], [EmployeeId])
VALUES 
('2024-01-15 09:30:00', '2024-01-17 14:00:00', 'COMPLETED', N'Đơn hàng giao thành công', N'123 Lê Lợi, Quận 1', N'TP.HCM', 'CASH', 2, 1),
('2024-02-10 10:15:00', '2024-02-12 16:30:00', 'COMPLETED', N'Khách hài lòng', N'45 Nguyễn Huệ', N'Đà Nẵng', 'CREDIT CARD', 3, 2),
('2024-03-05 14:20:00', NULL, 'WAITING', N'Đang chờ xử lý', N'78 Trần Hưng Đạo', N'Hà Nội', 'CASH', 4, 3),
('2024-04-12 08:45:00', '2024-04-13 11:20:00', 'COMPLETED', N'Giao hàng sớm', N'12 Lý Tự Trọng', N'Nha Trang', 'CREDIT CARD', 5, 1002),
('2024-05-20 16:00:00', NULL, 'CANCELED', N'Khách hủy đơn', N'67 Hùng Vương', N'Hải Phòng', 'CASH', 6, 1003),
('2024-06-18 11:30:00', '2024-06-20 09:45:00', 'COMPLETED', N'Giao thành công', N'99 Lê Đại Hành', N'Cần Thơ', 'CREDIT CARD', 7, 1004);