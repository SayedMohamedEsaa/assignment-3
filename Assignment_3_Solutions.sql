USE Northwind;
GO

/* =====================================================
   TASK 1 - Joins & Set Operations
   ===================================================== */

-- 1.1 Anti-Join: customers who have NEVER placed an order
SELECT c.CustomerID,
       c.CompanyName
FROM Customers AS c
LEFT JOIN Orders AS o
       ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL;
GO

-- 1.2 UNION: all unique cities of customers OR employees
SELECT City AS CityList
FROM Customers
UNION
SELECT City
FROM Employees;
GO

-- 1.3 SELF JOIN: employee next to their manager
-- LEFT JOIN is used so the top-level employee (no manager) is still listed.
SELECT e.FirstName + ' ' + e.LastName AS EmployeeName,
       m.FirstName + ' ' + m.LastName AS ManagerName
FROM Employees AS e
LEFT JOIN Employees AS m
       ON e.ReportsTo = m.EmployeeID;
GO

/* =====================================================
   TASK 2 - Subqueries
   ===================================================== */

-- 2.1 Non-correlated subquery in WHERE: price > overall average
SELECT ProductID,
       ProductName,
       UnitPrice
FROM Products
WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products);
GO

-- 2.2 Correlated subquery in SELECT: latest order date per customer
SELECT c.CustomerID,
       c.CompanyName,
       (SELECT MAX(o.OrderDate)
        FROM Orders AS o
        WHERE o.CustomerID = c.CustomerID) AS LatestOrderDate
FROM Customers AS c;
GO

/* =====================================================
   TASK 3 - Common Table Expressions (CTEs)
   ===================================================== */

-- 3.1 CTE: average UnitPrice per CategoryID, joined with Products & Categories
WITH CategoryAverages AS (
    SELECT CategoryID,
           AVG(UnitPrice) AS AvgCategoryPrice
    FROM Products
    GROUP BY CategoryID
)
SELECT p.ProductName,
       c.CategoryName,
       p.UnitPrice,
       ca.AvgCategoryPrice
FROM CategoryAverages AS ca
INNER JOIN Products   AS p ON p.CategoryID = ca.CategoryID
INNER JOIN Categories AS c ON c.CategoryID = p.CategoryID;
GO

-- 3.2 Extend 3.1 with PriceDifference = UnitPrice - AvgCategoryPrice
WITH CategoryAverages AS (
    SELECT CategoryID,
           AVG(UnitPrice) AS AvgCategoryPrice
    FROM Products
    GROUP BY CategoryID
)
SELECT p.ProductName,
       c.CategoryName,
       p.UnitPrice,
       ca.AvgCategoryPrice,
       p.UnitPrice - ca.AvgCategoryPrice AS PriceDifference
FROM CategoryAverages AS ca
INNER JOIN Products   AS p ON p.CategoryID = ca.CategoryID
INNER JOIN Categories AS c ON c.CategoryID = p.CategoryID;
GO
