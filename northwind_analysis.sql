-- Northwind sales analysis
-- The database contains fictional sample sales from Microsoft.
-- Use Northwind in SSMS. All these queries also run in the included SQLite copy.

-- 1. How many orders and customers placed orders?
SELECT COUNT(*) AS total_orders, COUNT(DISTINCT CustomerID) AS active_customers
FROM Orders;

-- 2. What is the total revenue after discounts?
SELECT ROUND(SUM(UnitPrice * Quantity * (1 - Discount)), 2) AS total_sales
FROM [Order Details];

-- 3. Which products have the highest net sales? (See the top five rows.)
SELECT p.ProductName,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM [Order Details] d
JOIN Products p ON d.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY sales DESC;

-- 4. Which categories have the highest sales?
SELECT c.CategoryName,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM [Order Details] d
JOIN Products p ON d.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY sales DESC;

-- 5. Which shipping countries have the highest sales?
SELECT o.ShipCountry,
       COUNT(DISTINCT o.OrderID) AS orders,
       ROUND(SUM(d.UnitPrice * d.Quantity * (1 - d.Discount)), 2) AS sales
FROM Orders o
JOIN [Order Details] d ON o.OrderID = d.OrderID
GROUP BY o.ShipCountry
ORDER BY sales DESC;

-- 6. How many orders did each customer place?
SELECT c.CustomerID, c.CompanyName, COUNT(o.OrderID) AS orders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CompanyName
ORDER BY orders DESC;

-- 7. Which customers placed at least 10 orders?
SELECT CustomerID, COUNT(*) AS orders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 10
ORDER BY orders DESC;

-- 8. How many orders were shipped after the required date?
-- ShippedDate is when the order was shipped, not the final delivery date.
SELECT COUNT(*) AS shipped_orders,
       SUM(CASE WHEN ShippedDate > RequiredDate THEN 1 ELSE 0 END) AS shipped_late
FROM Orders
WHERE ShippedDate IS NOT NULL;
