-- PROJECT: ECommerce Sales Analysis
-- AUTHOR: AISHWARYA NAGIRIPATI 
-- TOOLS: MySQL, JOIN, GROUP BY, Aggregation

CREATE DATABASE ECommerce_Sales_Analysis;
USE ECommerce_Sales_Analysis;

-- 1. Tables Creation
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2. Data Insertion
INSERT INTO Customers VALUES (1, 'Sai', 'Hyderabad'), (2, 'Priya', 'Warangal');
INSERT INTO Products VALUES (101, 'Laptop', 'Electronics', 55000), (102, 'Mobile', 'Electronics', 20000), (103, 'T-Shirt', 'Fashion', 999);
INSERT INTO Orders VALUES (1001, 1, '2024-01-10', 55999), (1002, 2, '2024-01-11', 25000), (1003, 1, '2024-01-12', 999);
INSERT INTO OrderDetails VALUES (1, 1001, 101, 1), (2, 1002, 102, 1), (3, 1003, 103, 1);

-- 3. ANALYSIS QUERIES

-- Q1: Category-wise Total Items Sold
SELECT p.Category, SUM(o.Quantity) AS TotalItemsSold
FROM Products p JOIN OrderDetails o ON p.ProductID = o.ProductID
GROUP BY p.Category;

-- Q2: Category-wise Revenue
SELECT p.Category, SUM(o.Quantity * p.Price) AS Revenue
FROM Products p JOIN OrderDetails o ON p.ProductID = o.ProductID
GROUP BY p.Category;

-- Q3: Top 1 Selling Product by Revenue
SELECT p.ProductName, SUM(o.Quantity * p.Price) AS TotalRevenue
FROM Products p JOIN OrderDetails o ON p.ProductID = o.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC LIMIT 1;
