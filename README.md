# 🛒 ShoppingDM – Shopping Management Database System

## 📌 Project Overview

ShoppingDM is a relational database management project developed using **MySQL**. The main purpose of this project is to design and implement a database system for managing the daily operations of an online shopping platform.

The system provides an organized way to store and manage customer information, product details, product categories, customer orders, payment records, and shipping information.

This project demonstrates the practical implementation of SQL queries, relational database concepts, table relationships, primary keys, foreign keys, constraints, joins, and aggregate functions.

It is designed to maintain data consistency, reduce data redundancy, and establish proper relationships between different entities of a shopping management system.

## 🎯 Project Objectives

The main objectives of this project are:

- To design a structured relational database for an online shopping system.
- To manage customer information and their contact details.
- To organize products into different categories.
- To maintain product prices and available product information.
- To manage customer orders and their associated details.
- To maintain payment records and payment statuses.
- To track shipping addresses and delivery statuses.
- To establish relationships between database tables using primary and foreign keys.
- To perform different SQL operations for retrieving, inserting, updating, and deleting records.
- To implement aggregate functions for analyzing database information.

## 🛠️ Technologies Used

- **Database Management System:** MySQL
- **Query Language:** SQL
- **Development Tool:** MySQL Workbench
- **Version Control:** GitHub

## 🗂️ Database Structure

The ShoppingDM database consists of seven main tables:

### 1. Customers
Stores information about registered customers.

**Attributes:**
- custID (Primary Key)
- custName
- email
- phone

### 2. Categories
Stores different product categories available in the shopping system.

**Attributes:**
- catID (Primary Key)
- catName

### 3. Products
Stores product information, including product names, prices, and their associated categories.

**Attributes:**
- proID (Primary Key)
- proPrice
- proName
- catID (Foreign Key)

### 4. Orders
Maintains customer order records, including order locations and dates.

**Attributes:**
- orderID (Primary Key)
- custID (Foreign Key)
- orderLocation
- orderDate

### 5. Payments
Stores payment information associated with customer orders.

**Attributes:**
- payID (Primary Key)
- payAmount
- payStatus
- orderID (Foreign Key)

### 6. OrderDetails
Stores the details of products included in each order, including quantities and unit prices.

**Attributes:**
- detailID (Primary Key)
- orderID (Foreign Key)
- proID (Foreign Key)
- quantity
- unitPrice

### 7. Shipping
Maintains shipping and delivery information for customer orders.

**Attributes:**
- shippingID (Primary Key)
- orderID (Foreign Key)
- shippingAddress
- shippingStatus
- dispatchDate
- deliveryDate

## 🔗 Database Relationships

The database implements the following relationships:

- **Customers → Orders:** One-to-Many relationship. One customer can place multiple orders.
- **Categories → Products:** One-to-Many relationship. One category can contain multiple products.
- **Orders → Payments:** One-to-One relationship enforced through a UNIQUE foreign key.
- **Orders → Shipping:** One-to-One relationship enforced through a UNIQUE foreign key.
- **Orders → OrderDetails:** One-to-Many relationship. One order can contain multiple product details.
- **Products → OrderDetails:** One-to-Many relationship. One product can appear in multiple order details.

The OrderDetails table acts as an associative entity between Orders and Products, resolving their Many-to-Many relationship.

## ⚙️ SQL Concepts Implemented

This project demonstrates the following SQL concepts:

### 1. Database and Table Creation
- CREATE DATABASE
- CREATE TABLE
- USE DATABASE

### 2. Data Manipulation Language (DML)
- INSERT INTO
- UPDATE
- DELETE

### 3. Data Retrieval
- SELECT
- WHERE
- ORDER BY concepts can be explored as an extension.

### 4. Constraints
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK

### 5. SQL Joins
- INNER JOIN
- RIGHT JOIN

### 6. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

### 7. Grouping
- GROUP BY

## 📊 Sample Database Operations

The project includes practical SQL queries to perform different database operations, such as:

- Retrieving products with prices greater than 10,000.
- Finding orders placed from Rawalpindi.
- Adding new customers and product categories.
- Updating product prices.
- Updating shipping statuses.
- Deleting customer and category records.
- Displaying customer names along with their order IDs and dates.
- Retrieving product information using RIGHT JOIN.
- Counting the total orders placed by each customer.
- Calculating total payment amounts according to payment status.
- Finding the total number of products and their average, highest, and lowest prices.

## 📁 Project Files

| File Name | Description |
|---|---|
| ShoppingDM.sql | Complete SQL database script containing table creation, sample records, and queries. |
| README.md | Project overview, database structure, relationships, and documentation. |

## 🚀 How to Run This Project

Follow these steps to run the ShoppingDM database:

1. Install MySQL Server on your computer.
2. Install and open MySQL Workbench.
3. Download or clone this GitHub repository.
4. Open the `ShoppingDM.sql` file in MySQL Workbench.
5. Execute the complete SQL script.
6. The ShoppingDM database and its seven tables will be created.
7. Explore the inserted sample records and execute the provided SQL queries.

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Relational database design and implementation.
- Understanding entities, attributes, and relationships.
- Implementing primary and foreign key constraints.
- Managing structured data using SQL.
- Performing CRUD operations.
- Writing SQL JOIN queries.
- Using aggregate functions and GROUP BY.
- Understanding database integrity and consistency.
- Working with MySQL Workbench.
- Managing and publishing database projects using GitHub.

## 👨‍💻 Author

**Usman Umar**

BS Computer Science Student

GitHub: [@usman2006umar-debug](https://github.com/usman2006umar-debug)

---

⭐ If you find this project useful, feel free to explore the repository and learn from its SQL implementation.

**Thank you for visiting my project!**
