CREATE TABLE Location (
    ZipCode INT PRIMARY KEY,
    State VARCHAR(20) NOT NULL,
    City VARCHAR(20) NOT NULL
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY, 
    CustomerFirstName VARCHAR(20) NOT NULL,
    CustomerLastName VARCHAR(20),
    PhoneNumber VARCHAR(13) NOT NULL CHECK (PhoneNumber LIKE '08[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
    Email VARCHAR(30) NOT NULL CHECK (Email LIKE '%_@__%.__%'),
    Address VARCHAR(255) NOT NULL,
    ZipCode INT NOT NULL,
    CONSTRAINT fk_ZipCode FOREIGN KEY (ZipCode) REFERENCES Location(ZipCode)
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY,
    WarehouseLocation VARCHAR(20) NOT NULL
);

CREATE TABLE Shipping (
    ShipmentID INT PRIMARY KEY,
    ShipmentAddress VARCHAR(255) NOT NULL,
    ShipmentDate DATE NOT NULL,
    WarehouseID INT NOT NULL,
    CONSTRAINT fk_Warehouse FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID)
);

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(20) NOT NULL
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(30) NOT NULL,
    CategoryID INT NOT NULL,
    ProductDescription VARCHAR(100) NOT NULL,
    PricePerUnit DECIMAL(8,0) NOT NULL,
    CONSTRAINT fk_Category FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE SalesRep (
    SalesRepID INT PRIMARY KEY,
    SalesRepFirstName VARCHAR(20) NOT NULL,
    SalesRepLastName VARCHAR(20),
    SalesRepEmail VARCHAR(30) NOT NULL CHECK (SalesRepEmail LIKE '%_@__%.__%')
);

CREATE TABLE T_Order (
    OrderID INT PRIMARY KEY,
    ProductID INT NOT NULL,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalPrice DECIMAL(10,0) NOT NULL,
    SalesRepID INT NOT NULL,
    ShipmentID INT NOT NULL,
    CONSTRAINT fk_Product FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
    CONSTRAINT fk_Customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT fk_SalesRep FOREIGN KEY (SalesRepID) REFERENCES SalesRep(SalesRepID),
    CONSTRAINT fk_Shipment FOREIGN KEY (ShipmentID) REFERENCES Shipping(ShipmentID)
);

CREATE TABLE T_Transaction (
    TransactionID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL CHECK (PaymentMethod IN ('Cash', 'Bank Transfer', 'Credit Card', 'E-Wallet')),
    PaymentStatus VARCHAR(10) NOT NULL CHECK (PaymentStatus IN ('Pending', 'Paid')),
    Discount DECIMAL(3,2) DEFAULT 0,
    CONSTRAINT fk_Order FOREIGN KEY (OrderID) REFERENCES T_Order(OrderID)
);

