

CREATE DATABASE IF NOT EXISTS DataDigger;
USE DataDigger;

-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Address VARCHAR(255) NOT NULL
);

-- 2. Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- 3. Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price INT NOT NULL,
    Stock INT NOT NULL
);

-- 4. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal INT NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


-- 1. CUSTOMERS QUERIES

INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@example.com', '12 MG Road, Surat'),
('Bob', 'bob@example.com', '45 Ring Road, Ahmedabad'),
('Alice', 'alice.smith@example.com', '88 Station Road, Vadodara'),
('Charlie', 'charlie@example.com', '19 Vesu Main Road, Surat'),
('Diana', 'diana@example.com', '7 CG Road, Ahmedabad');

SELECT * FROM Customers;

UPDATE Customers
SET Address = '101 Adajan Gam, Surat'
WHERE CustomerID = 1;

SELECT * FROM Customers
WHERE Name = 'Alice';

-- Delete a customer using their CustomerID
DELETE FROM Customers
WHERE CustomerID = 5;


-- 2. ORDERS QUERIES



INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 1800),
(2, CURDATE() - INTERVAL 12 DAY, 950),
(1, CURDATE() - INTERVAL 20 DAY, 3200),
(3, CURDATE() - INTERVAL 45 DAY, 600),
(4, CURDATE() - INTERVAL 2 DAY, 2400);


SELECT * FROM Orders
WHERE CustomerID = 1;

-- Update an order's total amount
UPDATE Orders
SET TotalAmount = 2100
WHERE OrderID = 1;

-- Retrieve orders placed in the last 30 days
SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Retrieve the highest, lowest, and average order amount
SELECT
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;

-- Delete an order using its OrderID
DELETE FROM Orders
WHERE OrderID = 4;


-- 3. PRODUCTS QUERIES

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Mouse', 799, 25),
('Mechanical Keyboard', 2499, 15),
('USB-C Hub', 1299, 0),
('Gaming Headset', 1899, 10),
('Desk Lamp', 599, 30);

SELECT * FROM Products
ORDER BY Price DESC;

-- Update the price of a specific product
UPDATE Products
SET Price = 899
WHERE ProductID = 1;

-- Retrieve products whose price is between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Retrieve the most expensive and cheapest product using MAX() and MIN()
SELECT MAX(Price) AS MostExpensivePrice FROM Products;
SELECT MIN(Price) AS CheapestPrice FROM Products;

-- Delete a product if it's out of stock
DELETE FROM Products
WHERE Stock = 0;


-- 4. ORDERDETAILS QUERIES

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 2, 1798),
(1, 5, 1, 599),
(2, 5, 1, 599),
(3, 2, 1, 2499),
(5, 4, 1, 1899);

-- Retrieve all order details for a specific order
SELECT * FROM OrderDetails
WHERE OrderID = 1;

-- Calculate the total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- Retrieve the top 3 most ordered products
SELECT
    ProductID,
    SUM(Quantity) AS TotalQuantityOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;

-- Count how many times a specific product has been sold using COUNT()
SELECT
    ProductID,
    COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1
GROUP BY ProductID;