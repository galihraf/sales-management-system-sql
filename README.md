# 📊 Sales Management System: Enterprise Database Design & Analytics

## 📌 Project Overview
This project is an end-to-end database design and data analysis solution developed for the **Sales Management System**. Created as part of the Magang dan Studi Independen Bersertifikat (MSIB) Batch VII at Metrodata Academy (Data Engineer With SQL Approach), this project focuses on transforming unnormalized, redundant business data into a highly structured relational database, coupled with advanced analytical queries to extract actionable business insights.

**Tech Stack:** Microsoft SQL Server (T-SQL), Database Normalization (1NF - 3NF), Data Modeling, Business Intelligence.

## 🎯 Business Problem & Objectives
Large-scale retail operations often face data anomalies, redundant records, and poor integration across sales, inventory, and shipping departments. 
This project aims to:
1. Restructure the data architecture using **3rd Normal Form (3NF)** to ensure data integrity and eliminate redundancy.
2. Implement **Stored Procedures** to secure all Data Manipulation Language (DML) operations against SQL Injection.
3. Develop automated analytical reporting using **Views and User-Defined Functions (UDFs)** to support data-driven decision-making.

## 🏗️ Database Schema & Normalization
The database was systematically normalized from 1NF to 3NF, resulting in a robust physical data model consisting of 9 relational tables:

*   **Core Entities:** 
    *   `Product` & `Category`: Manages product catalog and pricing.
    *   `Customer` & `Location`: Stores client demographics and geographical data.
    *   `SalesRep`: Tracks employee data for performance evaluation.
    *   `Warehouse`: Manages storage facilities.
*   **Transactional Entities:** 
    *   `Order` (T_Order): The central fact table recording purchases.
    *   `Transaction` (T_Transaction): Tracks payment methods and real-time payment statuses.
    *   `Shipping`: Monitors logistics, delivery dates, and warehouse routing.

*<img width="771" height="726" alt="Image" src="https://github.com/user-attachments/assets/6dd3e6ec-9b06-4237-8cb4-00e74c5e195b" />*

### Normalization Process (1NF to 3NF)
The database was systematically transformed to eliminate data anomalies and dependency issues:
*   **1NF:** Ensured all attributes contain atomic values (e.g., separating singular entities from raw data).
*   **2NF:** Eliminated partial dependencies by ensuring all non-key attributes are fully functional on the primary key (e.g., separating `Product` and `Customer` details from the `Order` table).
*   **3NF:** Removed transitive dependencies. For instance, separating `City` and `State` into a standalone `Location` table linked via `ZipCode`, and moving `CategoryName` to a dedicated `Category` table.

### 📚 Data Dictionary
<details>
<summary><b>Click to expand the Data Dictionary</b></summary>

#### 1. Customer Table
| Field Name | Data Type | Field Size | Description |
| :--- | :--- | :--- | :--- |
| `CustomerID` | INT (PK) | 5 | Unique identifier for all customers |
| `CustomerFirstName` | VARCHAR | 20 | First name of the customer |
| `PhoneNumber` | VARCHAR | 13 | Contact number (Format: 08NNNNNNNNNNN) |
| `Email` | VARCHAR | 30 | Contact email (Must contain '@') |
| `ZipCode` | INT (FK) | 5 | Foreign Key referencing Location table |

#### 2. Product Table
| Field Name | Data Type | Field Size | Description |
| :--- | :--- | :--- | :--- |
| `ProductID` | INT (PK) | 5 | Unique identifier for each product |
| `ProductName` | VARCHAR | 30 | Name of the product |
| `CategoryID` | INT (FK) | 3 | Foreign Key referencing Category table |
| `PricePerUnit` | DECIMAL | 8,0 | Price of the product per unit |

#### 3. T_Order (Fact Table)
| Field Name | Data Type | Field Size | Description |
| :--- | :--- | :--- | :--- |
| `OrderID` | INT (PK) | 5 | Unique identifier for each order |
| `ProductID` | INT (FK) | 5 | Reference to Product table |
| `CustomerID`| INT (FK) | 5 | Reference to Customer table |
| `OrderDate` | DATE | 10 | Date the order was placed |
| `Quantity` | INT | 4 | Number of items ordered |
| `TotalPrice` | DECIMAL | 10,0 | Total price calculation |

*(Note: This is a summarized dictionary of core tables highlighting primary constraints and types).*
</details>

## 💡 Key Analytical Features (Business Questions Answered)

Instead of just writing queries, this project is built to answer critical business questions:

### 1. Customer & Sales Demographics
*   *Who are our most valuable customers?* 
    `sp_GetCustomersSortedByTotalPurchase` aggregates and ranks customers by their lifetime value based on 'Paid' transactions.
*   *Where is our customer base concentrated?* 
    `sp_GetCustomersByLocation` allows dynamic parameterized filtering to locate users by City or State.

### 2. Inventory & Product Performance
*   *What are our top-selling products generating the most revenue?* 
    `vw_TopSellingProducts` calculates total quantity sold and revenue (e.g., identifying Laptops and Smartphones as primary revenue drivers).
*   *Which products are dead stock?* 
    `vw_UnorderedProducts` utilizes `WHERE NOT EXISTS` logic to pinpoint items that have never been purchased.
*   *Dynamic Revenue Calculation:* 
    `fn_ProductRevenue` and `fn_TotalOrdersByProduct` act as modular scalar functions to instantly calculate the total revenue and order volume for any given `ProductID`.

### 3. Operational & Logistics Tracking
*   *How is our sales team performing?* 
    `vw_SalesBySalesRep` tracks total revenue generated per employee to evaluate KPIs.
*   *What is the shipping schedule for a specific quarter?* 
    `sp_GetShippingDetailsByDate` securely filters logistics data within a specified date range, mapping shipments to their respective origin warehouses.
*   *How do we securely update payment statuses?* 
    `sp_UpdatePaymentStatus` provides a safe, parameterized method to update ongoing transactions.
