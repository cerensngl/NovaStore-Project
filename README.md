# 🛒 NovaStore — E-Commerce Data Management System

> A relational database project developed for managing products, customers, orders, and sales operations in an e-commerce environment.

## 📌 Project Overview

**NovaStore** is a relational database project developed for a fictional e-commerce platform. The project focuses on database design, data management, SQL querying, reporting, and basic database administration.

The project was developed using **Microsoft SQL Server with Docker on macOS**.

---

## 🎯 Project Objectives

* Design a relational e-commerce database
* Create tables and establish relationships
* Insert and manage sample data
* Write SQL queries for business analysis
* Use JOIN, GROUP BY, and aggregate functions
* Create a reusable SQL View
* Practice database backup operations
* Manage the project using Git and GitHub

---

## 🗄️ Database Structure

Database name:

```text
NovaStoreDB
```

### Main Tables

| Table          | Description                   |
| -------------- | ----------------------------- |
| `Categories`   | Product categories            |
| `Products`     | Product and stock information |
| `Customers`    | Customer information          |
| `Orders`       | Customer orders               |
| `OrderDetails` | Products included in orders   |

### Relationships

```text
Categories → Products
Customers → Orders
Orders → OrderDetails ← Products
```

Primary and foreign keys are used to maintain relationships and data integrity.

---

## 📊 Sample Data

The database includes:

* 5 categories
* 10–12+ products
* 5–6 customers
* 8–10+ orders
* Related order details

---

## 🔎 SQL Analysis

The project includes SQL queries for:

* Low-stock product analysis
* Customer order reports
* Customer product analysis
* Product count by category
* Customer revenue analysis
* Order date analysis

### SQL Concepts

```text
SELECT • WHERE • ORDER BY
INNER JOIN • LEFT JOIN
GROUP BY • COUNT() • SUM()
DATEDIFF() • GETDATE()
```

---

## 👁️ SQL View

A reusable SQL Server View was created:

```text
vw_SiparisOzet
```

It combines customer, order, product, and quantity information to simplify frequently used JOIN queries.

---

## 💾 Database Backup

The project includes a `BACKUP DATABASE` operation for `NovaStoreDB`.

The original project requirement specifies:

```text
C:\Yedek\
```

Since the project was developed on **macOS using Docker**, the actual backup location depends on the SQL Server container and its mounted volumes.

---

## 🐳 Technologies

* **Microsoft SQL Server**
* **T-SQL**
* **Docker**
* **macOS**
* **Git & GitHub**

---

## 📂 Repository Structure

```text
NovaStore-Project/
│
├── NovaStore_Project.sql
├── images/
│   ├── tablo1.png
│   ├── tablo2.png
│   ├── ...
│   └── tablo8.png
│
└── .gitignore
```

---

## 📸 Project Screenshots

Database implementation and table screenshots are available in the `images` folder.

![NovaStore Database](images/tablo1.png)

![NovaStore Database](images/tablo2.png)

![NovaStore Database](images/tablo3.png)

![NovaStore Database](images/tablo4.png)

---

## ⚙️ How to Run

```bash
git clone https://github.com/cerensngl/NovaStore-Project.git
cd NovaStore-Project
```

Start the SQL Server Docker environment and execute:

```text
NovaStore_Project.sql
```

using a SQL Server-compatible database client.

---

## 🎓 Learning Outcomes

This project provided practical experience with:

* Relational database design
* DDL, DML and DQL
* Primary & Foreign Keys
* JOIN operations
* Aggregate functions
* SQL Views
* Database backup concepts
* Docker-based SQL Server
* Git and GitHub

