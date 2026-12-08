# 🗄️ Data_Digger – SQL Database Management & Analysis

<p align="center">

# 👩‍💻 Author

**Drashti Vasukul**

A BCA student interested in SQL, Python, AI, Machine Learning, and Data Science. Currently building practical database management and data analysis skills through hands-on learning and projects.

---

<p align="center">

## ⭐ DATA_DIGGER

### Explore Data. Learn SQL. Build Skills.

**Keep Learning • Keep Practicing • Keep Growing**


# 🔍 DATA_DIGGER

### Explore Data. Manage Records. Discover Insights.

**A Practical SQL Database Project**

Built using MySQL | Database Management | SQL Query Practice

</p>

---

## 📌 About The Project

**Data_Digger** is a practical SQL database management project developed to understand how relational databases work and how data can be stored, managed, updated, deleted, retrieved, and analyzed using SQL.

The project demonstrates the creation of a structured database with four interconnected tables: Customer, Orders, Products, and OrderDetails.

It focuses on fundamental SQL operations, including CREATE, INSERT, SELECT, UPDATE, DELETE, WHERE, ORDER BY, BETWEEN, aggregate functions, and foreign key relationships.

Through this project, different database operations are performed on sample customer, order, and product records to understand how real-world business information can be organized and managed efficiently.

The project also introduces relational database concepts by connecting tables through Primary Keys and Foreign Keys.

---

## 🎯 Project Objectives

The main objectives of Data_Digger are:

- To understand database creation and management.
- To create multiple relational database tables.
- To insert records into database tables.
- To retrieve specific records using SELECT statements.
- To modify existing records using UPDATE.
- To remove records using DELETE.
- To filter records using WHERE conditions.
- To sort records using ORDER BY.
- To retrieve data within a specific range using BETWEEN.
- To understand Primary Key and Foreign Key relationships.
- To perform calculations using aggregate functions.
- To analyze customer orders and product quantities.
- To understand relationships between multiple tables.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management |
| SQL | Database Query Language |
| MySQL Command Line | Executing SQL Queries |

---

## 🗄️ Database Information

<badge color="success">Database Created</badge>

**Database Name:** `Data_Digger`

The database contains four main tables:

<box border radius="lg" gap={3} padding={3}>
  <box gap={1}>
    **1. Customer**

    <text color="secondary" size="sm">Stores customer information such as customer ID, name, email, and address.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **2. Orders**

    <text color="secondary" size="sm">Stores order information, customer references, order dates, and total amounts.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **3. Products**

    <text color="secondary" size="sm">Stores product names, prices, product IDs, and available stock.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **4. OrderDetails**

    <text color="secondary" size="sm">Stores individual order items, product references, quantities, and subtotals.</text>
  </box>
</box>

---

## 📊 Database Schema

### 1. Customer Table

Stores the basic information of customers.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Unique customer ID |
| Name | VARCHAR(100) | Customer name |
| Email | VARCHAR(100) | Customer email |
| Address | VARCHAR(100) | Customer address |

**Primary Key:** `CustomerID`

### 2. Orders Table

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Unique order ID |
| CustomerID | INT | Reference to Customer |
| OrderDate | DATE | Date of order |
| TotalAmount | DECIMAL(10,2) | Total order amount |

**Primary Key:** `OrderID`

**Foreign Key:** `CustomerID` references `Customer(CustomerID)`.

### 3. Products Table

Stores product-related information.

| Column | Data Type | Description |
|---|---|---|
| ProductID | INT | Unique product ID |
| ProductName | VARCHAR(50) | Name of product |
| Price | DECIMAL(10,2) | Product price |
| Stock | INT | Available stock |

**Primary Key:** `ProductID`

### 4. OrderDetails Table

Stores details of products included in orders.

| Column | Data Type | Description |
|---|---|---|
| OrderDetailID | INT | Unique order detail ID |
| OrderID | INT | Reference to Orders |
| ProductID | INT | Reference to Products |
| Quantity | INT | Number of products |
| SubTotal | DECIMAL(10,2) | Subtotal amount |

**Primary Key:** `OrderDetailID`

**Foreign Keys:**
- `OrderID` references `Orders(OrderID)`.
- `ProductID` references `Products(ProductID)`.

---

## 🔗 Database Relationships

The Data_Digger database uses foreign keys to establish relationships between tables.

```text
          CUSTOMER
              |
              | CustomerID
              |
              ▼
            ORDERS
              |
              | OrderID
              |
              ▼
         ORDERDETAILS
              ▲
              |
              | ProductID
              |
           PRODUCTS
```

### Relationship Explanation

- One customer can have multiple orders.
- One order can contain multiple order details.
- One product can appear in multiple order details.
- Foreign keys help maintain referential integrity between related tables.

---

# 💻 SQL Implementation & Practical Queries

## 1. Database Creation

First, a database named `Data_Digger` is created.

```sql
CREATE DATABASE Data_Digger;

USE Data_Digger;
```

To remove an existing database before recreating it, the following command can be used:

```sql
DROP DATABASE IF EXISTS Data_Digger;
```

---

## 2. Customer Table Operations

### Create Customer Table

```sql
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(100)
);
```

### Insert Customer Records

```sql
INSERT INTO Customer VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Drashti', 'drashti@gmail.com', 'Junagadh'),
(3, 'Rohit', 'rohit@gmail.com', 'Rajkot'),
(4, 'Amrita', 'amrita@gmail.com', 'Surat'),
(5, 'Nena', 'nena@gmail.com', 'Vadodara');
```

### Retrieve All Customers

```sql
SELECT * FROM Customer;
```

### Update Customer Address

```sql
UPDATE Customer
SET Address = 'Gandhinagar'
WHERE CustomerID = 1;
```

### Delete Customer Record

```sql
DELETE FROM Customer
WHERE CustomerID = 5;
```

### Retrieve a Specific Customer

```sql
SELECT *
FROM Customer
WHERE Name = 'Alice';
```

**Concepts Covered:**
- CREATE TABLE
- INSERT INTO
- SELECT
- UPDATE
- DELETE
- WHERE
- PRIMARY KEY

---

## 3. Orders Table Operations

### Create Orders Table

```sql
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customer(CustomerID)
);
```

### Insert Order Records

```sql
INSERT INTO Orders VALUES
(101, 1, '2026-12-01', 90000),
(102, 3, '2026-12-02', 15000),
(103, 2, '2026-12-03', 7500),
(104, 4, '2026-12-04', 9000),
(105, 4, '2026-12-05', 2000);
```

### Retrieve All Orders

```sql
SELECT * FROM Orders;
```

### Retrieve Orders of Customer ID 4

```sql
SELECT *
FROM Orders
WHERE CustomerID = 4;
```

### Update Order Amount

```sql
UPDATE Orders
SET TotalAmount = 950000
WHERE OrderID = 101;
```

### Delete an Order

```sql
DELETE FROM Orders
WHERE OrderID = 103;
```

### Retrieve Orders from the Last 30 Days

```sql
SELECT *
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;
```

### Find Highest, Lowest, and Average Order Amount

```sql
SELECT
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;
```

**Concepts Covered:**
- FOREIGN KEY
- UPDATE
- DELETE
- WHERE
- Date Functions
- CURDATE()
- INTERVAL
- MAX()
- MIN()
- AVG()

---

## 4. Products Table Operations

### Create Products Table

```sql
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);
```

### Insert Product Records

```sql
INSERT INTO Products VALUES
(1, 'Laptop', 40000, 12),
(2, 'Mouse', 500, 26),
(3, 'Keyboard', 1200, 19),
(4, 'Mobile', 25000, 8),
(5, 'Headphones', 1500, 0);
```

### Retrieve All Products

```sql
SELECT * FROM Products;
```

### Sort Products by Price

```sql
SELECT *
FROM Products
ORDER BY Price DESC;
```

### Update Product Price

```sql
UPDATE Products
SET Price = 4500
WHERE ProductID = 5;
```

### Delete Products with Zero Stock

```sql
DELETE FROM Products
WHERE Stock = 0;
```

### Retrieve Products Within a Price Range

```sql
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;
```

### Find Maximum and Minimum Product Price

```sql
SELECT
    MAX(Price),
    MIN(Price)
FROM Products;
```

**Concepts Covered:**
- ORDER BY
- DESC
- UPDATE
- DELETE
- BETWEEN
- MAX()
- MIN()

---

## 5. OrderDetails Table Operations

### Create OrderDetails Table

```sql
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);
```

### Insert Order Details

```sql
INSERT INTO OrderDetails VALUES
(1, 101, 1, 1, 40000),
(2, 101, 2, 2, 1000),
(3, 102, 4, 1, 25000),
(4, 104, 3, 1, 1200),
(5, 105, 2, 1, 500);
```

### Retrieve All Order Details

```sql
SELECT *
FROM OrderDetails;
```

### Retrieve Details of Order ID 101

```sql
SELECT *
FROM OrderDetails
WHERE OrderID = 101;
```

### Calculate Total Subtotal

```sql
SELECT SUM(SubTotal)
FROM OrderDetails;
```

### Retrieve Top 3 Most Ordered Products

```sql
SELECT
    ProductID,
    SUM(Quantity) AS TotalQun
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQun DESC
LIMIT 3;
```

### Count Order Detail Records for Product ID 2

```sql
SELECT COUNT(*) AS TotalOrders
FROM OrderDetails
WHERE ProductID = 2;
```

**Concepts Covered:**
- FOREIGN KEY
- SUM()
- COUNT()
- GROUP BY
- ORDER BY
- DESC
- LIMIT

---

# 📈 Project Results & Analysis

The following results are based on the executed SQL operations in the practical file.

## Customer Table

- Initially, 5 customer records were inserted.
- Customer ID 1 address was updated to Gandhinagar.
- Customer ID 5 was deleted.
- Final customer records: 4.

## Orders Table

- Initially, 5 orders were inserted.
- Order ID 101 amount was updated to 950000.
- Order ID 103 was deleted.
- Final order records: 4.

| Metric | Result |
|---|---:|
| Highest Order Amount | 950,000 |
| Lowest Order Amount | 2,000 |
| Average Order Amount | 244,000 |

## Products Table

- Initially, 5 products were inserted.
- Product ID 5 price was updated to 4500.
- Products with zero stock were deleted.
- Final product records: 4.

| Product | Price | Stock |
|---|---:|---:|
| Laptop | 40,000 | 12 |
| Mouse | 500 | 26 |
| Keyboard | 1,200 | 19 |
| Mobile | 25,000 | 8 |

## OrderDetails Analysis

| Metric | Result |
|---|---:|
| Total Subtotal | 67,700 |
| Highest Ordered Product Quantity | 3 |
| Product ID with Highest Quantity | 2 |
| Order Detail Records for Product ID 2 | 2 |

### Key Observations

1. The database successfully manages four related tables.
2. Foreign keys establish relationships between customers, orders, and products.
3. UPDATE and DELETE operations modify existing database records.
4. The BETWEEN operator retrieves products within a specified price range.
5. Aggregate functions help calculate maximum, minimum, average, and total values.
6. GROUP BY helps identify the most ordered products based on total quantity.

---

# 📚 SQL Concepts Covered

| No. | SQL Concept | Purpose |
|---:|---|---|
| 1 | CREATE DATABASE | Creates a database |
| 2 | USE | Selects a database |
| 3 | DROP DATABASE | Deletes a database |
| 4 | CREATE TABLE | Creates a table |
| 5 | INSERT INTO | Adds records |
| 6 | SELECT | Retrieves records |
| 7 | UPDATE | Modifies records |
| 8 | DELETE | Removes records |
| 9 | WHERE | Filters records |
| 10 | PRIMARY KEY | Uniquely identifies records |
| 11 | FOREIGN KEY | Connects related tables |
| 12 | ORDER BY | Sorts records |
| 13 | DESC | Sorts in descending order |
| 14 | BETWEEN | Filters a range of values |
| 15 | SUM() | Calculates total |
| 16 | AVG() | Calculates average |
| 17 | MAX() | Finds maximum value |
| 18 | MIN() | Finds minimum value |
| 19 | COUNT() | Counts records |
| 20 | GROUP BY | Groups records |
| 21 | LIMIT | Restricts output records |
| 22 | CURDATE() | Returns current date |
| 23 | INTERVAL | Works with date intervals |

---

# 🎓 Learning Outcomes

After completing this project, I gained practical experience in:

- Understanding relational database structures.
- Creating and managing multiple SQL tables.
- Working with Primary Keys and Foreign Keys.
- Performing CRUD operations.
- Managing customer and product information.
- Updating and deleting database records.
- Applying filtering and sorting conditions.
- Using aggregate functions for calculations.
- Grouping data for meaningful analysis.
- Understanding relationships between different tables.
- Writing and executing SQL queries in MySQL.

---

# 🚀 Future Learning Goals

This project provides a foundation for learning more advanced SQL concepts.

My future learning goals include:

- SQL Joins (INNER JOIN, LEFT JOIN, RIGHT JOIN).
- Database Normalization (1NF, 2NF, 3NF).
- Subqueries.
- CASE WHEN Statements.
- Views.
- Indexes.
- Stored Procedures.
- Triggers.
- Advanced Database Management.
- SQL for Data Analytics.

---

# 📂 Project Structure

```text
Data_Digger/
│
├── README.md
│
└── Data_Digger.sql
```

*The SQL file contains the database creation statements, table definitions, sample records, and practical queries.*

---

# 👩‍💻 Author

**Drashti Vasukul**

A BCA student interested in SQL, Python, AI, Machine Learning, and Data Science. Currently building practical database management and data analysis skills through hands-on learning and projects.

---

<p align="center">

## ⭐ DATA_DIGGER

### Explore Data. Learn SQL. Build Skills.

**Keep Learning • Keep Practicing • Keep Growing**

</p>