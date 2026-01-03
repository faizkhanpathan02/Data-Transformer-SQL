USE DataTransformer;

-- 1. INNER JOIN: See orders with customer names
SELECT 
    Orders.OrderID,
    Orders.OrderDate,
    Orders.TotalAmount,
    Customers.FirstName,
    Customers.LastName
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- 2. LEFT JOIN: See all customers (even those with no orders)
SELECT 
    Customers.CustomerID,
    Customers.FirstName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 3. RIGHT JOIN: See all orders
SELECT 
    Orders.OrderID,
    Orders.TotalAmount,
    Customers.FirstName,
    Customers.LastName
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 4. FULL OUTER JOIN (MySQL Version)
-- Since you are using MySQL, use this special UNION code:
SELECT Customers.FirstName, Orders.OrderID
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT Customers.FirstName, Orders.OrderID
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 5. Subquery: Find High-Value Customers
SELECT FirstName, LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID 
    FROM Orders 
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- 6. Employees with salaries above average
SELECT FirstName, LastName, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. Extract Year and Month from OrderDate
SELECT 
    OrderDate,
    EXTRACT(YEAR FROM OrderDate) AS OrderYear,
    EXTRACT(MONTH FROM OrderDate) AS OrderMonth
FROM Orders;

-- 8. Calculate days since order (Difference between Now and OrderDate)
SELECT 
    OrderID,
    OrderDate,
    DATEDIFF(CURRENT_DATE, OrderDate) AS DaysSinceOrder
FROM Orders;

-- 9. Format the date to 'DD-MMM-YYYY' (e.g., 01-Jul-2023)
SELECT DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate 
FROM Orders;

-- 10. Combine First and Last Name
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- 11. Replace 'John' with 'Jonathan'
SELECT 
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;

-- 12. Uppercase and Lowercase conversion
SELECT 
    UPPER(FirstName) AS UpperFirst,
    LOWER(LastName) AS LowerLast
FROM Customers;

-- 13. Trim extra spaces from Email
SELECT TRIM(Email) AS CleanEmail
FROM Customers;

-- 14. Running Total of Sales (Window Function)
SELECT 
    OrderID, 
    OrderDate, 
    TotalAmount,
    SUM(TotalAmount) OVER (ORDER BY OrderID) AS RunningTotal
FROM Orders;

-- 15. Rank orders by amount (Highest to Lowest)
SELECT 
    OrderID, 
    TotalAmount,
    RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

-- 16. Assign Discount based on Amount (CASE Statement)
SELECT 
    OrderID,
    TotalAmount,
    CASE 
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS DiscountStatus
FROM Orders;

-- 17. Categorize Salaries (CASE Statement)
SELECT 
    FirstName,
    Salary,
    CASE 
        WHEN Salary >= 70000 THEN 'High'
        WHEN Salary >= 55000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;