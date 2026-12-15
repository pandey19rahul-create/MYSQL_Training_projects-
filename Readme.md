# Data Digger - E-Commerce Store Database (PR. 1)

## Project Overview
**Data Digger** is a relational database project built using MySQL for an e-commerce platform (`ECommerceStore`). It demonstrates core database design principles—including primary keys, foreign key relationships, and auto-incrementing IDs—alongside essential SQL operations such as CRUD (Create, Read, Update, Delete), filtering, sorting, grouping, and aggregate/window functions.

---

## Database Schema

The `ECommerceStore` database consists of four core tables:

### 1. `Customer`
Stores customer profile and contact information.
* **`Customer_ID`** (`INT`, Primary Key, `AUTO_INCREMENT`): Unique identifier for each customer.
* **`Name`** (`VARCHAR(200)`, `NOT NULL`): Full name of the customer.
* **`Email`** (`VARCHAR(200)`): Customer email address.
* **`Address`** (`VARCHAR(200)`): Shipping/billing address.

### 2. `Orders`
Tracks customer orders and transaction totals.
* **`OrderID`** (`INT`, Primary Key, `AUTO_INCREMENT`): Unique identifier for each order.
* **`CustomerID`** (`INT`, Foreign Key): References `Customer(Customer_ID)`.
* **`OrderDate`** (`DATE`): Date when the order was placed.
* **`TotalAmount`** (`INT`): Total monetary value of the order.

### 3. `Product`
Maintains the store's product catalog and inventory levels.
* **`ProductID`** (`INT`, Primary Key, `AUTO_INCREMENT`): Unique identifier for each product.
* **`ProductName`** (`VARCHAR(200)`): Name of the product.
* **`Price`** (`INT`): Unit price of the product.
* **`Stock`** (`INT`): Available inventory count.

### 4. `OrderDetails`
Links orders to specific products and records line-item quantities and subtotals.
* **`OrderDetailID`** (`INT`, Primary Key, `AUTO_INCREMENT`): Unique identifier for each line item.
* **`OrderID`** (`INT`, Foreign Key): References `Orders(OrderID)`.
* **`ProductID`** (`INT`, Foreign Key): References `Product(ProductID)`.
* **`Quantity`** (`INT`): Number of units ordered.
* **`SubTotal`** (`INT`): Calculated line-item total (`Price * Quantity`).

---

## Key SQL Operations Implemented

The `PR1DataDigger.sql` script executes the following tasks across each table:

* **Customer Management:**
  * Inserting sample customer records.
  * Retrieving all customer details and filtering by specific names (`Alice`).
  * Updating customer address details and deleting specific customer records.
* **Order Processing & Analytics:**
  * Recording sample orders linked to existing customers.
  * Updating order totals and deleting canceled orders.
  * Filtering orders older than 30 days using `DATEDIFF()` and `CURDATE()`.
  * Calculating order statistics (`MAX`, `MIN`, and `AVG` order amounts).
* **Product Catalog & Inventory:**
  * Populating product listings and sorting items by price in descending order (`ORDER BY Price DESC`).
  * Updating product pricing and removing out-of-stock items (`Stock <= 0`).
  * Filtering products within a specific price range (`BETWEEN 500 AND 2000`).
  * Identifying the most expensive and cheapest products using `MAX()` and `MIN()` window functions.
* **Order Details & Sales Reporting:**
  * Recording itemized product quantities and subtotals per order.
  * Calculating total store revenue using `SUM(SubTotal)`.
  * Identifying the top 3 most frequently ordered products using `GROUP BY`, `COUNT()`, `ORDER BY`, and `LIMIT`.

---

## How to Run

1. **Prerequisites:** Ensure you have MySQL Server installed along with a client such as MySQL Workbench, DBeaver, or the MySQL Command Line Client.
2. **Execute the Script:**
   * Open `PR1DataDigger.sql` in your SQL client.
   * Run the entire script to create the `ECommerceStore` database, build the tables, populate the sample data, and execute the analytical queries.
3. **Note on Execution:** Before running the `OrderDetails` section, ensure the table name spelling (`OrderDetails` vs. `OrderDeatils`) and the `ProductID` / `SubTotal` column definitions in your `CREATE TABLE` statement match your `INSERT` queries so the script executes cleanly without schema mismatches.
