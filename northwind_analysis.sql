-- Northwind sales questions
-- 1. Total orders and customers
SELECT COUNT(*) AS total_orders, COUNT(DISTINCT CustomerID) AS customers
FROM Orders;

-- 2. Sales after discount
SELECT ROUND(SUM(UnitPrice * Quantity * (1 - Discount)), 2) AS sales
FROM [Order Details];

-- 3. Sales by product
SELECT p.ProductName,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM [Order Details] d
JOIN Products p ON d.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY sales DESC;

-- 4. Sales by category
SELECT c.CategoryName,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM [Order Details] d
JOIN Products p ON d.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY sales DESC;

-- 5. Sales by country
SELECT o.ShipCountry, COUNT(DISTINCT o.OrderID) AS orders,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM Orders o
JOIN [Order Details] d ON o.OrderID = d.OrderID
GROUP BY o.ShipCountry
ORDER BY sales DESC;

-- 6. Orders per customer
SELECT c.CompanyName, COUNT(o.OrderID) AS orders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CompanyName
ORDER BY orders DESC;

-- 7. Customers with 10 or more orders
SELECT CustomerID, COUNT(*) AS orders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 10
ORDER BY orders DESC;

-- 8. Orders shipped after the required date
SELECT COUNT(*) AS shipped_orders,
       SUM(CASE WHEN ShippedDate > RequiredDate THEN 1 ELSE 0 END) AS late
FROM Orders
WHERE ShippedDate IS NOT NULL;
