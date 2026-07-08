-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertLocation @ZipCode = 10110, @State = 'Jakarta', @City = 'Jakarta Pusat';
EXEC sp_InsertLocation @ZipCode = 60119, @State = 'Jawa Timur', @City = 'Surabaya';
EXEC sp_InsertLocation @ZipCode = 40123, @State = 'Jawa Barat', @City = 'Bandung';
EXEC sp_InsertLocation @ZipCode = 80225, @State = 'Bali', @City = 'Denpasar';
EXEC sp_InsertLocation @ZipCode = 70122, @State = 'Kalimantan Selatan', @City = 'Banjarmasin';
EXEC sp_InsertLocation @ZipCode = 50233, @State = 'Jawa Tengah', @City = 'Semarang';
EXEC sp_InsertLocation @ZipCode = 20212, @State = 'Sumatera Utara', @City = 'Medan';
EXEC sp_InsertLocation @ZipCode = 60232, @State = 'Jawa Timur', @City = 'Malang';
EXEC sp_InsertLocation @ZipCode = 10245, @State = 'DKI Jakarta', @City = 'Jakarta Selatan';
EXEC sp_InsertLocation @ZipCode = 30312, @State = 'Sumatera Selatan', @City = 'Palembang';


-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertCustomer @CustomerID = 1, @CustomerFirstName = 'Andi', @CustomerLastName = 'Wijaya', @PhoneNumber = '081234567890', @Email = 'andi.wijaya@example.com', @Address = 'Jl. Merdeka 1', @ZipCode = 10110;
EXEC sp_InsertCustomer @CustomerID = 2, @CustomerFirstName = 'Budi', @CustomerLastName = 'Santoso', @PhoneNumber = '081234567891', @Email = 'budi.santoso@example.com', @Address = 'Jl. Merdeka 2', @ZipCode = 60119;
EXEC sp_InsertCustomer @CustomerID = 3, @CustomerFirstName = 'Citra', @CustomerLastName = 'Amalia', @PhoneNumber = '081234567892', @Email = 'citra.amalia@example.com', @Address = 'Jl. Merdeka 3', @ZipCode = 40123;
EXEC sp_InsertCustomer @CustomerID = 4, @CustomerFirstName = 'Dedi', @CustomerLastName = 'Saputra', @PhoneNumber = '081234567893', @Email = 'dedi.saputra@example.com', @Address = 'Jl. Merdeka 4', @ZipCode = 80225;
EXEC sp_InsertCustomer @CustomerID = 5, @CustomerFirstName = 'Eka', @CustomerLastName = 'Wulandari', @PhoneNumber = '081234567894', @Email = 'eka.wulandari@example.com', @Address = 'Jl. Merdeka 5', @ZipCode = 70122;
EXEC sp_InsertCustomer @CustomerID = 6, @CustomerFirstName = 'Feri', @CustomerLastName = 'Irawan', @PhoneNumber = '081234567895', @Email = 'feri.irawan@example.com', @Address = 'Jl. Merdeka 6', @ZipCode = 50233;
EXEC sp_InsertCustomer @CustomerID = 7, @CustomerFirstName = 'Gina', @CustomerLastName = 'Lestari', @PhoneNumber = '081234567896', @Email = 'gina.lestari@example.com', @Address = 'Jl. Merdeka 7', @ZipCode = 20212;
EXEC sp_InsertCustomer @CustomerID = 8, @CustomerFirstName = 'Hendra', @CustomerLastName = 'Susilo', @PhoneNumber = '081234567897', @Email = 'hendra.susilo@example.com', @Address = 'Jl. Merdeka 8', @ZipCode = 60232;
EXEC sp_InsertCustomer @CustomerID = 9, @CustomerFirstName = 'Indah', @CustomerLastName = 'Permata', @PhoneNumber = '081234567898', @Email = 'indah.permata@example.com', @Address = 'Jl. Merdeka 9', @ZipCode = 10245;
EXEC sp_InsertCustomer @CustomerID = 10, @CustomerFirstName = 'Joko', @CustomerLastName = 'Purnomo', @PhoneNumber = '081234567899', @Email = 'joko.purnomo@example.com', @Address = 'Jl. Merdeka 10', @ZipCode = 30312;



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertWarehouse @WarehouseID = 1, @WarehouseLocation = 'Gudang Jakarta';
EXEC sp_InsertWarehouse @WarehouseID = 2, @WarehouseLocation = 'Gudang Surabaya';
EXEC sp_InsertWarehouse @WarehouseID = 3, @WarehouseLocation = 'Gudang Bandung';
EXEC sp_InsertWarehouse @WarehouseID = 4, @WarehouseLocation = 'Gudang Semarang';
EXEC sp_InsertWarehouse @WarehouseID = 5, @WarehouseLocation = 'Gudang Medan';



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertShipping @ShipmentID = 1, @ShipmentAddress = 'Jl. Kirim 1, Jakarta', @ShipmentDate = '2023-01-15', @WarehouseID = 1;
EXEC sp_InsertShipping @ShipmentID = 2, @ShipmentAddress = 'Jl. Kirim 2, Surabaya', @ShipmentDate = '2023-02-20', @WarehouseID = 2;
EXEC sp_InsertShipping @ShipmentID = 3, @ShipmentAddress = 'Jl. Kirim 3, Bandung', @ShipmentDate = '2023-03-10', @WarehouseID = 3;
EXEC sp_InsertShipping @ShipmentID = 4, @ShipmentAddress = 'Jl. Kirim 4, Semarang', @ShipmentDate = '2023-04-05', @WarehouseID = 4;
EXEC sp_InsertShipping @ShipmentID = 5, @ShipmentAddress = 'Jl. Kirim 5, Medan', @ShipmentDate = '2023-05-01', @WarehouseID = 5;



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertCategory @CategoryID = 1, @CategoryName = 'Electronics';
EXEC sp_InsertCategory @CategoryID = 2, @CategoryName = 'Fashion';
EXEC sp_InsertCategory @CategoryID = 3, @CategoryName = 'Books';
EXEC sp_InsertCategory @CategoryID = 4, @CategoryName = 'Furniture';
EXEC sp_InsertCategory @CategoryID = 5, @CategoryName = 'Toys';



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertProduct @ProductID = 1, @ProductName = 'Laptop', @CategoryID = 1, @ProductDescription = 'High-performance laptop', @PricePerUnit = 15000000;
EXEC sp_InsertProduct @ProductID = 2, @ProductName = 'Smartphone', @CategoryID = 1, @ProductDescription = 'Latest model smartphone', @PricePerUnit = 8000000;
EXEC sp_InsertProduct @ProductID = 3, @ProductName = 'Jeans', @CategoryID = 2, @ProductDescription = 'Comfortable blue jeans', @PricePerUnit = 300000;
EXEC sp_InsertProduct @ProductID = 4, @ProductName = 'T-Shirt', @CategoryID = 2, @ProductDescription = 'Cotton t-shirt', @PricePerUnit = 100000;
EXEC sp_InsertProduct @ProductID = 5, @ProductName = 'Novel', @CategoryID = 3, @ProductDescription = 'Bestselling novel', @PricePerUnit = 50000;
EXEC sp_InsertProduct @ProductID = 6, @ProductName = 'Sofa', @CategoryID = 4, @ProductDescription = 'Comfortable sofa', @PricePerUnit = 5000000;
EXEC sp_InsertProduct @ProductID = 7, @ProductName = 'Action Figure', @CategoryID = 5, @ProductDescription = 'Popular action figure', @PricePerUnit = 250000;
EXEC sp_InsertProduct @ProductID = 8, @ProductName = 'Desk', @CategoryID = 4, @ProductDescription = 'Wooden office desk', @PricePerUnit = 2000000;
EXEC sp_InsertProduct @ProductID = 9, @ProductName = 'Puzzle', @CategoryID = 5, @ProductDescription = '500-piece puzzle', @PricePerUnit = 150000;
EXEC sp_InsertProduct @ProductID = 10, @ProductName = 'Tablet', @CategoryID = 1, @ProductDescription = 'Portable tablet device', @PricePerUnit = 5000000;



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertSalesRep @SalesRepID = 1, @SalesRepFirstName = 'Fajar', @SalesRepLastName = 'Pratama', @SalesRepEmail = 'fajar.pratama@example.com';
EXEC sp_InsertSalesRep @SalesRepID = 2, @SalesRepFirstName = 'Gita', @SalesRepLastName = 'Rahmawati', @SalesRepEmail = 'gita.rahmawati@example.com';
EXEC sp_InsertSalesRep @SalesRepID = 3, @SalesRepFirstName = 'Hani', @SalesRepLastName = 'Setiawan', @SalesRepEmail = 'hani.setiawan@example.com';
EXEC sp_InsertSalesRep @SalesRepID = 4, @SalesRepFirstName = 'Ilham', @SalesRepLastName = 'Nugroho', @SalesRepEmail = 'ilham.nugroho@example.com';
EXEC sp_InsertSalesRep @SalesRepID = 5, @SalesRepFirstName = 'Jati', @SalesRepLastName = 'Saputra', @SalesRepEmail = 'jati.saputra@example.com';



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertOrder @OrderID = 1, @ProductID = 1, @CustomerID = 1, @OrderDate = '2023-01-10', @Quantity = 1, @TotalPrice = 15000000, @SalesRepID = 1, @ShipmentID = 1;
EXEC sp_InsertOrder @OrderID = 2, @ProductID = 2, @CustomerID = 2, @OrderDate = '2023-02-05', @Quantity = 2, @TotalPrice = 16000000, @SalesRepID = 2, @ShipmentID = 2;
EXEC sp_InsertOrder @OrderID = 3, @ProductID = 3, @CustomerID = 3, @OrderDate = '2023-03-12', @Quantity = 3, @TotalPrice = 900000, @SalesRepID = 1, @ShipmentID = 3;
EXEC sp_InsertOrder @OrderID = 4, @ProductID = 4, @CustomerID = 4, @OrderDate = '2023-04-15', @Quantity = 2, @TotalPrice = 200000, @SalesRepID = 3, @ShipmentID = 4;
EXEC sp_InsertOrder @OrderID = 5, @ProductID = 5, @CustomerID = 5, @OrderDate = '2023-05-20', @Quantity = 5, @TotalPrice = 250000, @SalesRepID = 4, @ShipmentID = 5;
EXEC sp_InsertOrder @OrderID = 6, @ProductID = 6, @CustomerID = 6, @OrderDate = '2023-06-10', @Quantity = 1, @TotalPrice = 5000000, @SalesRepID = 5, @ShipmentID = 1;
EXEC sp_InsertOrder @OrderID = 7, @ProductID = 7, @CustomerID = 7, @OrderDate = '2023-07-25', @Quantity = 3, @TotalPrice = 750000, @SalesRepID = 1, @ShipmentID = 2;
EXEC sp_InsertOrder @OrderID = 8, @ProductID = 8, @CustomerID = 8, @OrderDate = '2023-08-10', @Quantity = 1, @TotalPrice = 2000000, @SalesRepID = 2, @ShipmentID = 3;
EXEC sp_InsertOrder @OrderID = 9, @ProductID = 9, @CustomerID = 9, @OrderDate = '2023-09-15', @Quantity = 2, @TotalPrice = 300000, @SalesRepID = 3, @ShipmentID = 4;
EXEC sp_InsertOrder @OrderID = 10, @ProductID = 10, @CustomerID = 10, @OrderDate = '2023-10-20', @Quantity = 1, @TotalPrice = 5000000, @SalesRepID = 4, @ShipmentID = 5;
EXEC sp_InsertOrder @OrderID = 11, @ProductID = 1, @CustomerID = 2, @OrderDate = '2023-11-05', @Quantity = 2, @TotalPrice = 16000000, @SalesRepID = 2, @ShipmentID = 1;
EXEC sp_InsertOrder @OrderID = 12, @ProductID = 3, @CustomerID = 3, @OrderDate = '2023-11-12', @Quantity = 1, @TotalPrice = 900000, @SalesRepID = 1, @ShipmentID = 2;
EXEC sp_InsertOrder @OrderID = 13, @ProductID = 4, @CustomerID = 4, @OrderDate = '2023-11-15', @Quantity = 3, @TotalPrice = 600000, @SalesRepID = 3, @ShipmentID = 3;
EXEC sp_InsertOrder @OrderID = 14, @ProductID = 6, @CustomerID = 5, @OrderDate = '2023-11-20', @Quantity = 2, @TotalPrice = 10000000, @SalesRepID = 4, @ShipmentID = 4;
EXEC sp_InsertOrder @OrderID = 15, @ProductID = 7, @CustomerID = 6, @OrderDate = '2023-11-25', @Quantity = 1, @TotalPrice = 250000, @SalesRepID = 5, @ShipmentID = 5;
EXEC sp_InsertOrder @OrderID = 16, @ProductID = 8, @CustomerID = 7, @OrderDate = '2023-12-01', @Quantity = 1, @TotalPrice = 2000000, @SalesRepID = 1, @ShipmentID = 1;
EXEC sp_InsertOrder @OrderID = 17, @ProductID = 9, @CustomerID = 8, @OrderDate = '2023-12-05', @Quantity = 5, @TotalPrice = 750000, @SalesRepID = 2, @ShipmentID = 2;
EXEC sp_InsertOrder @OrderID = 18, @ProductID = 10, @CustomerID = 9, @OrderDate = '2023-12-10', @Quantity = 1, @TotalPrice = 5000000, @SalesRepID = 3, @ShipmentID = 3;
EXEC sp_InsertOrder @OrderID = 19, @ProductID = 2, @CustomerID = 10, @OrderDate = '2023-12-15', @Quantity = 2, @TotalPrice = 16000000, @SalesRepID = 4, @ShipmentID = 4;
EXEC sp_InsertOrder @OrderID = 20, @ProductID = 1, @CustomerID = 1, @OrderDate = '2023-12-20', @Quantity = 3, @TotalPrice = 45000000, @SalesRepID = 5, @ShipmentID = 5;



-- Insert Data ke Tabel Location dengan Stored Procedure
EXEC sp_InsertTransaction @TransactionID = 1, @OrderID = 1, @PaymentMethod = 'Credit Card', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 2, @OrderID = 2, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Pending', @Discount = 0.05;
EXEC sp_InsertTransaction @TransactionID = 3, @OrderID = 3, @PaymentMethod = 'E-Wallet', @PaymentStatus = 'Paid', @Discount = 0.10;
EXEC sp_InsertTransaction @TransactionID = 4, @OrderID = 4, @PaymentMethod = 'Credit Card', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 5, @OrderID = 5, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Pending', @Discount = 0.25;
EXEC sp_InsertTransaction @TransactionID = 6, @OrderID = 6, @PaymentMethod = 'E-Wallet', @PaymentStatus = 'Paid', @Discount = 0.15;
EXEC sp_InsertTransaction @TransactionID = 7, @OrderID = 7, @PaymentMethod = 'Credit Card', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 8, @OrderID = 8, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Pending', @Discount = 0.05;
EXEC sp_InsertTransaction @TransactionID = 9, @OrderID = 9, @PaymentMethod = 'E-Wallet', @PaymentStatus = 'Paid', @Discount = 0.50;
EXEC sp_InsertTransaction @TransactionID = 10, @OrderID = 10, @PaymentMethod = 'Credit Card', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 11, @OrderID = 11, @PaymentMethod = 'Cash', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 12, @OrderID = 12, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Paid', @Discount = 0.05;
EXEC sp_InsertTransaction @TransactionID = 13, @OrderID = 13, @PaymentMethod = 'E-Wallet', @PaymentStatus = 'Pending', @Discount = 0.10;
EXEC sp_InsertTransaction @TransactionID = 14, @OrderID = 14, @PaymentMethod = 'Cash', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 15, @OrderID = 15, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Pending', @Discount = 0.25;
EXEC sp_InsertTransaction @TransactionID = 16, @OrderID = 16, @PaymentMethod = 'E-Wallet', @PaymentStatus = 'Paid', @Discount = 0.15;
EXEC sp_InsertTransaction @TransactionID = 17, @OrderID = 17, @PaymentMethod = 'Cash', @PaymentStatus = 'Paid', @Discount = 0.00;
EXEC sp_InsertTransaction @TransactionID = 18, @OrderID = 18, @PaymentMethod = 'Bank Transfer', @PaymentStatus = 'Pending', @Discount = 0.05;
EXEC sp_InsertTransaction @TransactionID = 19, @OrderID = 19, @PaymentMethod = 'Cash', @PaymentStatus = 'Paid', @Discount = 0.50;
EXEC sp_InsertTransaction @TransactionID = 20, @OrderID = 20, @PaymentMethod = 'Credit Card', @PaymentStatus = 'Paid', @Discount = 0.00;
