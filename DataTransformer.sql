-- Project   : Data Transformer
-- Covers    : Joins, Subqueries, Date functions, String functions, Window functions, CASE


-- Fresh start, so the script can be run again and again
DROP DATABASE IF EXISTS DataTransformer;
CREATE DATABASE DataTransformer;
USE DataTransformer;


-- Tables

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    RegistrationDate DATE,
    Email VARCHAR(100)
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


-- Sample data

INSERT INTO Customers (CustomerID, FirstName, LastName, RegistrationDate, Email) VALUES
(1, 'John', 'Doe', '2022-03-15', 'john.doe@email.com'),
(2, 'Jane', 'Smith', '2022-04-20', 'jane.smith@email.com'),
(3, 'Michael', 'Brown', '2022-06-10', 'michael.brown@email.com'),
(4, 'Emily', 'Davis', '2023-01-05', 'emily.davis@email.com'),
(5, 'Robert', 'Wilson', '2023-05-12', '  robert.wilson@email.com  ');   -- spaces on purpose, used in query 13

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-07-05', 1200.00),
(104, 3, '2023-07-07', 650.00),
(105, 4, '2023-07-10', 450.00),
(106, 2, '2023-07-12', 1100.00),
(107, 3, '2023-07-15', 300.00);

INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark',  'Johnson',  'Sales',  '2020-01-10', 50000),
(2, 'Susan', 'Lee',  'HR', '2021-03-20', 55000),
(3, 'David', 'Miller', 'IT', '2019-06-15', 65000),
(4, 'Sarah', 'Taylor', 'Finance', '2022-02-01', 42000),
(5, 'James', 'Anderson', 'IT', '2018-09-12', 80000);

-- check the data went in properly
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;


-- Part 1 : JOINS

-- 1. INNER JOIN - only customers who have orders
SELECT c.CustomerID, c.FirstName, c.LastName, c.Email,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 2. LEFT JOIN - all customers, even if they have no order (Robert gets NULL)
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN - all orders and the customer who placed them
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN - MySQL does not have it, so LEFT JOIN + RIGHT JOIN with UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;


-- Part 2 : SUBQUERIES

-- 5. customers who have an order bigger than the average order amount
SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- 6. employees who earn more than the average salary
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);


-- Part 3 : DATE FUNCTIONS

-- 7. year and month of every order
SELECT OrderID, OrderDate,
       YEAR(OrderDate)  AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;

-- 8. how many days ago the order was placed
SELECT OrderID, OrderDate, CURDATE() AS CurrentDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

-- 9. date in DD-Mon-YYYY format
SELECT OrderID, OrderDate,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;


-- Part 4 : STRING FUNCTIONS

-- 10. full name
SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- 11. replace John with Jonathan (only the select, table is not changed)
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;

-- 12. first name in capital, last name in small letters
SELECT FirstName, LastName,
       UPPER(FirstName) AS UpperName,
       LOWER(LastName)  AS LowerName
FROM Customers;

-- 13. remove extra spaces from email (brackets added so the spaces are visible)
SELECT CustomerID,
       CONCAT('[', Email, ']')       AS Email,
       CONCAT('[', TRIM(Email), ']') AS CleanEmail
FROM Customers;


-- Part 5 : WINDOW FUNCTIONS

-- 14. running total of order amount (date wise, OrderID breaks the tie)
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

-- 15. rank orders, biggest amount gets rank 1
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;


-- Part 6 : CASE

-- 16. discount - above 1000 is 10%, above 500 is 5%, otherwise none
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN 10
           WHEN TotalAmount > 500  THEN 5
           ELSE 0
       END AS DiscountPercentage,
       ROUND(TotalAmount - TotalAmount * CASE
           WHEN TotalAmount > 1000 THEN 0.10
           WHEN TotalAmount > 500  THEN 0.05
           ELSE 0
       END, 2) AS FinalAmount
FROM Orders;

-- 17. salary category - 60000 and above High, 45000 and above Medium, rest Low
SELECT EmployeeID, FirstName, LastName, Department, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 45000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;


