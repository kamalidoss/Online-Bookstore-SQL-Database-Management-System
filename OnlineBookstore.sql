-- Create Database
CREATE DATABASE OnlineBookstore;
USE OnlineBookstore;

-- Create Books Table
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(50) NOT NULL,
    ISBN VARCHAR(20) UNIQUE,
    Price DECIMAL(8,2) CHECK (Price > 0)
);

-- Create Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    BookID INT,
    OrderDate DATE NOT NULL,
    Quantity INT CHECK (Quantity > 0),

    FOREIGN KEY (BookID)
    REFERENCES Books(BookID)
);

-- ALTER TABLE – Add Default Constraint
ALTER TABLE Books
MODIFY ISBN VARCHAR(20) DEFAULT 'NOT-AVAILABLE';

-- INSERT, RETRIEVE & UPDATE with Constraints
-- Insert Records into Books Table
INSERT INTO Books (BookID, Title, Author, ISBN, Price)
VALUES
(1, 'SQL Basics', 'John Smith', 'ISBN101', 499.99),
(2, 'Database Design', 'Alice Brown', 'ISBN102', 650.50),
(3, 'Learning MySQL', 'David Lee', 'ISBN103', 799.00),
(4, 'Advanced SQL', 'Emma Wilson', 'ISBN104', 899.75),
(5, 'Data Analytics', 'Michael Scott', 'ISBN105', 550.25);

-- Insert Records into Orders Table
INSERT INTO Orders (OrderID, BookID, OrderDate, Quantity)
VALUES
(101, 1, '2026-05-10', 2),
(102, 3, '2026-05-11', 1),
(103, 2, '2026-05-12', 4);

-- Retrieve All Records
SELECT * FROM Books;

SELECT * FROM Orders;

-- Update a Record
-- Update Book Price
UPDATE Books
SET Price = 749.99
WHERE BookID = 3;

-- Update Order Quantity
UPDATE Orders
SET Quantity = 5
WHERE OrderID = 103;

-- DELETE vs TRUNCATE
-- DELETE Specific Rows
DELETE FROM Orders
WHERE OrderID = 102;

-- TRUNCATE Entire Table
TRUNCATE TABLE Orders;
