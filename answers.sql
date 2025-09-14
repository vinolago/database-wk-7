-- Q1.
SELECT
  OrderID,
  CustomerName,
  TRIM(product) AS Product
FROM ProductDetail,
JSON_TABLE(
  CONCAT(
    '["',
    REPLACE(Products, ',', '","'),
    '"]'
  ),
  '$[*]' COLUMNS(product VARCHAR(100) PATH '$')
) AS jt;

-- Q2. 
-- Step 1: Create Orders table
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerName VARCHAR(100)
);

-- Step 2: Insert Unique OrderID and CustomerName into Orders
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Step 3: Create OrderItems Table
CREATE TABLE OrderItems (
  OrderID INT,
  Product VARCHAR(100),
  Quantity INT,
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 4: Insert Data into OrderItems Table
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;


