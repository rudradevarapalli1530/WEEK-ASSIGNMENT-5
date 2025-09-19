
use sales_data;
-- Step 1: Create the table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATE
);

-- Step 2: Insert at least 10 rows of sample data
INSERT INTO Sales (SaleID, CustomerID, Product, Quantity, Price, SaleDate) VALUES
(1, 101, 'Laptop', 2, 55000.00, '2025-09-01'),
(2, 102, 'Smartphone', 3, 25000.00, '2025-09-02'),
(3, 103, 'Headphones', 5, 1500.00, '2025-09-02'),
(4, 101, 'Keyboard', 1, 1200.00, '2025-09-03'),
(5, 104, 'Mouse', 2, 800.00, '2025-09-03'),
(6, 105, 'Smartwatch', 1, 5000.00, '2025-09-04'),
(7, 106, 'Monitor', 2, 11000.00, '2025-09-05'),
(8, 102, 'Tablet', 1, 20000.00, '2025-09-05'),
(9, 107, 'Printer', 1, 9000.00, '2025-09-06'),
(10, 108, 'External Hard Drive', 3, 4500.00, '2025-09-06');
select *from Sales;
SELECT Product,
SUM(Quantity * Price) AS TotalRevenue
FROM Sales
GROUP BY Product;
SELECT CustomerID,
SUM(Quantity * Price) AS TotalSpent
FROM Sales
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 3;
SELECT 
    DATE_FORMAT(SaleDate, '%Y-%m') AS Month,
    SUM(Quantity * Price) AS MonthlyTotal
FROM Sales
WHERE YEAR(SaleDate) = 2025
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
ORDER BY Month;
SELECT 
    Product,
    SUM(Quantity) AS TotalQuantity
FROM Sales
GROUP BY Product
ORDER BY TotalQuantity DESC
LIMIT 1;



