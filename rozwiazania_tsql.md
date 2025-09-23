## Rozwiązania do ćwiczeń T-SQL

Zakładamy bazę `SampleStore` i tabele jak w `sample_db.sql`.

### 1. Podstawy SELECT
```sql
SELECT * FROM dbo.Products;
```
```sql
SELECT ProductName, UnitPrice FROM dbo.Products;
```

### 2. Warunki WHERE
```sql
SELECT * FROM dbo.Products WHERE UnitPrice BETWEEN 50 AND 200;
```
```sql
SELECT * FROM dbo.Customers WHERE City IN (N'Warszawa', N'Kraków', N'Wrocław');
```
```sql
SELECT * FROM dbo.Orders WHERE ShippedDate IS NULL;
```
```sql
SELECT * FROM dbo.Products WHERE ProductName LIKE N'Pro%';
```

### 3. Sortowanie ORDER BY
```sql
SELECT * FROM dbo.Products ORDER BY UnitPrice DESC;
```
```sql
SELECT * FROM dbo.Customers ORDER BY City ASC, CustomerName DESC;
```

### 4. Ograniczanie TOP
```sql
SELECT TOP (5) * FROM dbo.Products ORDER BY UnitPrice DESC;
```
```sql
SELECT TOP (10) PERCENT WITH TIES *
FROM dbo.Products
ORDER BY UnitPrice ASC;
```

### 5. CASE w projekcji
```sql
SELECT 
  ProductID,
  ProductName,
  UnitPrice,
  CASE 
    WHEN UnitPrice >= 200 THEN N'Drogi'
    WHEN UnitPrice >= 100 THEN N'Średni'
    ELSE N'Tani'
  END AS PriceCategory
FROM dbo.Products;
```
```sql
SELECT 
  OrderID,
  CASE WHEN ShippedDate IS NOT NULL THEN N'Wysłane' ELSE N'W trakcie' END AS StatusText
FROM dbo.Orders;
```

### 6. DISTINCT
```sql
SELECT DISTINCT City FROM dbo.Customers;
```
```sql
SELECT DISTINCT YEAR(OrderDate) AS OrderYear FROM dbo.Orders;
```

### 7. Funkcje daty i czasu
```sql
SELECT 
  OrderID,
  DATEDIFF(DAY, OrderDate, ShippedDate) AS LeadTimeDays
FROM dbo.Orders;
```
```sql
SELECT *
FROM dbo.Orders
WHERE OrderDate >= DATEADD(DAY, -30, CAST(GETDATE() AS date));
```

### 8. Funkcje tekstowe
```sql
SELECT ProductCode, LEFT(ProductName, 3) AS Prefix FROM dbo.Products;
```
```sql
SELECT ProductID, TRIM(ProductName) AS CleanName, REPLACE(ProductName, ' ', '-') AS Dashed
FROM dbo.Products;
```
```sql
SELECT ProductID, ProductName, CHARINDEX(N'Pro', ProductName) AS Pos
FROM dbo.Products
WHERE CHARINDEX(N'Pro', ProductName) > 0;
```

### 9. Funkcje logiczne
```sql
SELECT OrderID, ISNULL(ShippedDate, OrderDate) AS EffectiveDate FROM dbo.Orders;
```
```sql
SELECT OrderID, COALESCE(ShippedDate, OrderDate, GETDATE()) AS EffectiveDate FROM dbo.Orders;
```

### 10. Łączenia i agregacje (bonus)
```sql
SELECT 
  o.OrderID,
  SUM(oi.Quantity * p.UnitPrice) AS OrderValue
FROM dbo.Orders o
JOIN dbo.OrderItems oi ON oi.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = oi.ProductID
GROUP BY o.OrderID
ORDER BY OrderValue DESC;
```
```sql
SELECT TOP (3) WITH TIES 
  c.CustomerID,
  c.CustomerName,
  SUM(oi.Quantity * p.UnitPrice) AS TotalValue
FROM dbo.Customers c
JOIN dbo.Orders o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems oi ON oi.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = oi.ProductID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalValue DESC;
```
