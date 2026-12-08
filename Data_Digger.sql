-- Create Database
DROP DATABASE IF EXISTS Data_Digger;
CREATE DATABASE Data_Digger;
USE Data_Digger;

-- Create Customer Table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(100)    
);

-- Insert Data into Customer Table
INSERT INTO Customer VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Drashti', 'drashti@gmail.com', 'Junagadh'),
(3, 'Rohit', 'rohit@gmail.com', 'Rajkot'),
(4, 'Amrita', 'amrita@gmail.com', 'Surat'),
(5, 'Nena', 'nena@gmail.com', 'Vadodara');

-- Retrieve Data from Customer Table
SELECT * FROM Customer;

-- Update Customer Address
UPDATE Customer
SET Address = 'Gandhinagar'
WHERE CustomerID = 1;

-- Delete a Customer using CustomerID
DELETE FROM Customer
WHERE CustomerID = 5;

-- Display all Records whose name Alice
SELECT * FROM Customer
WHERE Name = 'Alice';

-- Create Order Table

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, '2026-12-01', 90000),
(102, 2, '2026-12-02', 15000),
(103, 3, '2026-12-03', 7500),
(104, 4, '2026-12-04', 9000),
(105, 4, '2026-12-05', 2000);

-- Retrieve all orders made by a specific customer
SELECT * FROM Orders
WHERE CustomerID = 4;

-- Update an order's total amount
UPDATE Orders
SET TotalAmount = 95000
WHERE OrderID = 101;

-- Delete an order using its OrderID
DELETE FROM Orders
WHERE OrderID = 103;

-- Retrieve orders placed in the last 30 days
SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Retrieve highest, lowest and average order amount
SELECT 
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;

-- Create Product Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Insert Data into Product Table
INSERT INTO Products VALUES
(1, 'Laptop', 40000, 12),
(2, 'Mouse', 500, 26),
(3, 'Keyboard', 1200, 19),
(4, 'Mobile', 25000, 8),
(5, 'Headphones', 1500, 0);

-- Retrieve all products sorted by price in descending order
SELECT * FROM Products
ORDER BY Price DESC;

-- Update the price of a specific product
UPDATE Products
SET Price = 4500
WHERE ProductID = 5;

-- Delete a product if it's out of stock
DELETE FROM Products
WHERE Stock = 0;

-- Retrieve products whose price is between ₹500 and ₹2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Retrieve the most expensive and cheapest product using MAX() and MIN()
SELECT MAX(Price), MIN(Price)
FROM Products;

-- Create OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert Data into OrderDetails Table
INSERT INTO OrderDetails VALUES
(1, 101, 1, 1, 40000),
(2, 101, 2, 2, 1000),
(3, 102, 4, 1, 25000),
(4, 104, 3, 1, 1200),
(5, 105, 2, 1, 500);

-- Retrieve all order details for a specific order
SELECT * FROM OrderDetails
WHERE OrderID = 101;    

-- Calculate total revenue using SUM()
SELECT SUM(SubTotal)
FROM OrderDetails;

-- Retrieve the top 3 most ordered products
SELECT ProductID, SUM(Quantity) AS TotalQun
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQun DESC
LIMIT 3;

-- Count how many times a specific product has been sold using COUNT()
SELECT COUNT(*) AS TotalOrders
FROM OrderDetails
WHERE ProductID = 2;