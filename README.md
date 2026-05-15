# Online Bookstore SQL Database Management System 📚

## Objective
The main objective of this project is to design and manage a relational database for an online bookstore using SQL. The project demonstrates the implementation of database constraints, relationships, and data manipulation operations such as INSERT, UPDATE, DELETE, and TRUNCATE.

---

## Project Description
This project contains two relational tables:

1. **Books**
   - Stores information about books available in the bookstore.
   - Includes constraints like PRIMARY KEY, UNIQUE, NOT NULL, CHECK, and DEFAULT.

2. **Orders**
   - Stores customer order details.
   - Connected to the Books table using a FOREIGN KEY relationship.

The project helps in understanding relational database concepts and maintaining data integrity using SQL constraints.

---

## Features
- Create relational database tables
- Apply PRIMARY KEY and FOREIGN KEY constraints
- Use UNIQUE, NOT NULL, CHECK, and DEFAULT constraints
- Insert and retrieve records
- Update records while maintaining constraints
- Delete selected rows using DELETE
- Remove all rows using TRUNCATE
- Maintain relational integrity between tables

---

## Technologies Used
- SQL
- MySQL / Relational Database Management System (RDBMS)

---

## SQL Concepts Covered
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE Constraint
- CHECK Constraint
- DEFAULT Constraint
- INSERT INTO
- SELECT Statement
- UPDATE Statement
- DELETE Statement
- TRUNCATE TABLE

---

## Database Schema

### Books Table
| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| BookID | INT | PRIMARY KEY |
| Title | VARCHAR(100) | NOT NULL |
| Author | VARCHAR(50) | NOT NULL |
| ISBN | VARCHAR(20) | UNIQUE, DEFAULT |
| Price | DECIMAL(8,2) | CHECK (Price > 0) |

### Orders Table
| Column Name | Data Type | Constraints |
|-------------|-----------|-------------|
| OrderID | INT | PRIMARY KEY |
| BookID | INT | FOREIGN KEY |
| OrderDate | DATE | NOT NULL |
| Quantity | INT | CHECK (Quantity > 0) |

---

## Learning Outcomes
By completing this project, you will learn:
- How to design relational databases
- How to establish table relationships
- How to enforce data integrity using constraints
- How to perform CRUD operations in SQL
- Difference between DELETE and TRUNCATE

---

## Conclusion
This project demonstrates the practical implementation of relational database concepts using SQL. It provides a strong foundation in database creation, constraint management, and data operations commonly used in real-world database applications.

---
