
-- ==========================================
-- DATA TRANSFORMER PROJECT
-- ==========================================

CREATE DATABASE Data_Transformer;
USE Data_Transformer;


-- ==========================================
-- 1. CREATE TABLES
-- ==========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);


-- ==========================================
-- 2. INSERT SAMPLE DATA
-- ==========================================

INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000);


-- ==========================================
-- 3. INNER JOIN
-- Retrieve all orders and customer details
-- where orders exist
-- ==========================================

SELECT
    Orders.OrderID,
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;


-- ==========================================
-- 4. LEFT JOIN
-- Retrieve all customers and their orders
-- ==========================================

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- ==========================================
-- 5. RIGHT JOIN
-- Retrieve all orders and customer details
-- ==========================================

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- ==========================================
-- 6. FULL OUTER JOIN
-- Retrieve all customers and orders
-- ==========================================

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- ==========================================
-- 7. SUBQUERY
-- Find customers who have placed orders
-- worth more than the average order amount
-- ==========================================

SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);


-- ==========================================
-- 8. SUBQUERY
-- Find employees with salaries above average
-- ==========================================

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- ==========================================
-- 9. EXTRACT YEAR AND MONTH FROM ORDER DATE
-- ==========================================

SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;


-- ==========================================
-- 10. CALCULATE DIFFERENCE BETWEEN DATES
-- ==========================================

SELECT
    OrderID,
    OrderDate,
    DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;


-- ==========================================
-- 11. FORMAT ORDER DATE
-- DD-MM-YYYY
-- ==========================================

SELECT
    OrderID,
    DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedDate
FROM Orders;


-- ==========================================
-- 12. CONCATENATE FIRST NAME AND LAST NAME
-- ==========================================

SELECT
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;


-- ==========================================
-- 13. REPLACE JOHN WITH JONATHAN
-- ==========================================

SELECT
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS NewName
FROM Customers;


-- ==========================================
-- 14. CONVERT FIRST NAME TO UPPERCASE
-- AND LAST NAME TO LOWERCASE
-- ==========================================

SELECT
    UPPER(FirstName) AS UpperFirstName,
    LOWER(LastName) AS LowerLastName
FROM Customers;


-- ==========================================
-- 15. TRIM EXTRA SPACES FROM EMAIL
-- ==========================================

SELECT
    CustomerID,
    TRIM(Email) AS CleanEmail
FROM Customers;


-- ==========================================
-- 16. CALCULATE RUNNING TOTAL OF ORDERS
-- ==========================================

SELECT
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER (
        ORDER BY OrderDate, OrderID
    ) AS RunningTotal
FROM Orders;


-- ==========================================
-- 17. RANK ORDERS BASED ON TOTAL AMOUNT
-- ==========================================

SELECT
    OrderID,
    TotalAmount,
    RANK() OVER (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;


-- ==========================================
-- 18. ASSIGN DISCOUNT BASED ON ORDER AMOUNT
-- 1000 OR ABOVE = 10%
-- 500 OR ABOVE = 5%
-- BELOW 500 = 0%
-- ==========================================

SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount >= 1000 THEN '10% Discount'
        WHEN TotalAmount >= 500 THEN '5% Discount'
        ELSE '0% Discount'
    END AS Discount
FROM Orders;


-- ==========================================
-- 19. CATEGORIZE EMPLOYEE SALARIES
-- ==========================================

SELECT
    EmployeeID,
    FirstName,
    Salary,
    CASE
        WHEN Salary >= 55000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;
