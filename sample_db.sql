/* SampleStore: lekka baza do ćwiczeń T-SQL (MS SQL Server) */

/* 1) Utworzenie bazy */
IF DB_ID(N'SampleStore') IS NULL
BEGIN
    EXEC('CREATE DATABASE SampleStore');
END;
GO

USE SampleStore;
GO

/* 2) Schemat */
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'dbo')
BEGIN
    EXEC('CREATE SCHEMA dbo');
END;
GO

/* Tabela: Customers */
IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL DROP TABLE dbo.Customers;
GO
CREATE TABLE dbo.Customers (
    CustomerID      INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName    NVARCHAR(200)  NOT NULL,
    City            NVARCHAR(100)  NULL,
    Email           NVARCHAR(200)  NULL,
    CreatedAt       DATETIME2(0)   NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

/* Tabela: Products */
IF OBJECT_ID(N'dbo.Products', N'U') IS NOT NULL DROP TABLE dbo.Products;
GO
CREATE TABLE dbo.Products (
    ProductID   INT IDENTITY(1,1) PRIMARY KEY,
    ProductCode NVARCHAR(50)   NOT NULL UNIQUE,
    ProductName NVARCHAR(200)  NOT NULL,
    UnitPrice   DECIMAL(10,2)  NOT NULL CHECK (UnitPrice >= 0),
    IsActive    BIT            NOT NULL DEFAULT 1
);
GO

/* Tabela: Orders */
IF OBJECT_ID(N'dbo.Orders', N'U') IS NOT NULL DROP TABLE dbo.Orders;
GO
CREATE TABLE dbo.Orders (
    OrderID     INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID  INT            NOT NULL,
    OrderDate   DATE           NOT NULL DEFAULT CAST(GETDATE() AS date),
    ShippedDate DATE           NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);
GO

/* Tabela: OrderItems */
IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NOT NULL DROP TABLE dbo.OrderItems;
GO
CREATE TABLE dbo.OrderItems (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID     INT           NOT NULL,
    ProductID   INT           NOT NULL,
    Quantity    INT           NOT NULL CHECK (Quantity > 0),
    CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
);
GO

/* 3) Dane przykładowe */
SET NOCOUNT ON;

INSERT INTO dbo.Customers (CustomerName, City, Email)
VALUES 
 (N'Jan Kowalski',      N'Warszawa', N'jan.kowalski@example.com'),
 (N'Anna Nowak',        N'Kraków',   N'anna.nowak@example.com'),
 (N'Piotr Wiśniewski',  N'Wrocław',  N'piotr.w@example.com'),
 (N'Maria Lewandowska', N'Gdańsk',   N'maria.l@example.com'),
 (N'Katarzyna Zielińska', N'Poznań', N'k.zielinska@example.com');

INSERT INTO dbo.Products (ProductCode, ProductName, UnitPrice, IsActive)
VALUES 
 (N'P-100', N'Pro Lamp',           249.90, 1),
 (N'P-101', N'Pro Keyboard',       399.00, 1),
 (N'P-102', N'Basic Mouse',         59.99, 1),
 (N'P-103', N'Office Chair',       699.00, 1),
 (N'P-104', N'USB-C Cable',         29.90, 1),
 (N'P-105', N'Premium Monitor',   1299.00, 1),
 (N'P-106', N'Notebook Stand',     119.00, 1),
 (N'P-107', N'Pro Headphones',     899.00, 1),
 (N'P-108', N'Webcam HD',          199.00, 1),
 (N'P-109', N'Desk Mat',            89.00, 1);

/* Losowe zamówienia z ostatnich miesięcy */
DECLARE @c1 INT = (SELECT MIN(CustomerID) FROM dbo.Customers);
DECLARE @c2 INT = (SELECT MAX(CustomerID) FROM dbo.Customers);

INSERT INTO dbo.Orders (CustomerID, OrderDate, ShippedDate)
VALUES 
 (@c1, DATEADD(DAY, -40, CAST(GETDATE() AS date)), DATEADD(DAY, -37, CAST(GETDATE() AS date))),
 (@c1, DATEADD(DAY, -25, CAST(GETDATE() AS date)), NULL),
 (@c2, DATEADD(DAY, -10, CAST(GETDATE() AS date)), DATEADD(DAY, -8, CAST(GETDATE() AS date))),
 (@c2, CAST(GETDATE() AS date), NULL),
 (@c1 + 2, DATEADD(DAY, -5, CAST(GETDATE() AS date)), DATEADD(DAY, -2, CAST(GETDATE() AS date)));

INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity)
SELECT o.OrderID, p.ProductID, v.q
FROM dbo.Orders o
JOIN (VALUES (N'P-100',2),(N'P-102',3),(N'P-105',1),(N'P-108',2),(N'P-104',5)) v(code,q)
  ON 1=1
JOIN dbo.Products p ON p.ProductCode = v.code
WHERE o.OrderID IN (SELECT TOP 3 OrderID FROM dbo.Orders ORDER BY OrderID);

/* Dodatkowe pozycje dla pozostałych zamówień */
INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity)
SELECT o.OrderID, p.ProductID, v.q
FROM dbo.Orders o
JOIN (VALUES (N'P-101',1),(N'P-103',1),(N'P-107',1)) v(code,q)
  ON 1=1
JOIN dbo.Products p ON p.ProductCode = v.code
WHERE o.OrderID IN (SELECT OrderID FROM dbo.Orders EXCEPT SELECT TOP 3 OrderID FROM dbo.Orders ORDER BY OrderID);

/* 4) Widok pomocniczy: wartość zamówienia */
IF OBJECT_ID(N'dbo.v_OrderValue', N'V') IS NOT NULL DROP VIEW dbo.v_OrderValue;
GO
CREATE VIEW dbo.v_OrderValue AS
SELECT 
  o.OrderID,
  SUM(oi.Quantity * p.UnitPrice) AS OrderValue
FROM dbo.Orders o
JOIN dbo.OrderItems oi ON oi.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = oi.ProductID
GROUP BY o.OrderID;
GO

/* 5) Krótkie sanity check */
SELECT COUNT(*) AS Customers FROM dbo.Customers;
SELECT COUNT(*) AS Products FROM dbo.Products;
SELECT COUNT(*) AS Orders FROM dbo.Orders;
SELECT COUNT(*) AS OrderItems FROM dbo.OrderItems;
