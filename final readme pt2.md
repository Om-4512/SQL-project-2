::: {align="center"}
# 📊 DataTransformer SQL Project

### Transforming Raw Data into Meaningful Insights with MySQL

```{=html}
<p>
```
`<img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">`{=html}
`<img src="https://img.shields.io/badge/Project-SQL%20Analysis-6C63FF?style=for-the-badge" alt="SQL Analysis">`{=html}
`<img src="https://img.shields.io/badge/Queries-17-20C997?style=for-the-badge" alt="17 Queries">`{=html}
`<img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" alt="Completed">`{=html}
```{=html}
</p>
```
**A practical MySQL project demonstrating joins, subqueries, date and
string functions, window functions, and conditional logic.**
:::

------------------------------------------------------------------------

## 📌 Table of Contents

-   [🌟 About the Project](#-about-the-project)
-   [🎯 Project Objectives](#-project-objectives)
-   [🛠️ Technologies Used](#️-technologies-used)
-   [🗄️ Database Structure](#️-database-structure)
-   [📚 SQL Concepts Covered](#-sql-concepts-covered)
-   [🔍 Query Showcase](#-query-showcase)
-   [📸 Output Screenshots](#-output-screenshots)
-   [🚀 How to Run the Project](#-how-to-run-the-project)
-   [📁 Project Files](#-project-files)
-   [👨‍💻 Author](#-author)

------------------------------------------------------------------------

## 🌟 About the Project

**DataTransformer** is a hands-on SQL project developed using **MySQL**.
It creates a database named `DataTransformer` and works with three
related tables: `Customers`, `Orders`, and `Employees`.

The project demonstrates how SQL can be used to retrieve, combine,
transform, format, rank, and analyze relational data through practical
queries.

> 💡 **Project idea:** Learn SQL by solving realistic data retrieval and
> transformation tasks and checking their outputs.

## 🎯 Project Objectives

-   Understand relationships between tables.
-   Retrieve related information using different types of joins.
-   Use subqueries to compare values with averages.
-   Extract and format date information.
-   Clean and transform text using string functions.
-   Calculate running totals and rankings with window functions.
-   Apply business rules using `CASE WHEN`.

## 🛠️ Technologies Used

  Tool / Technology    Purpose
  -------------------- ---------------------------------------
  🐬 MySQL             Database management and SQL execution
  🖥️ MySQL Workbench   Writing and running SQL queries
  📄 SQL               Data retrieval and transformation
  📸 PNG Screenshots   Query output documentation

------------------------------------------------------------------------

## 🗄️ Database Structure

**Database Name:** `DataTransformer`

The database contains three tables:

### 1. 👤 Customers

Stores customer information and registration dates.

  Column               Data Type        Description
  -------------------- ---------------- ---------------------
  `CustomerID`         `INT`            Primary Key
  `FirstName`          `VARCHAR(60)`    Customer first name
  `LastName`           `VARCHAR(50)`    Customer last name
  `Email`              `VARCHAR(100)`   Customer email
  `RegistrationDate`   `DATE`           Registration date

### 2. 🛒 Orders

Stores customer order details and total amounts.

  Column          Data Type         Description
  --------------- ----------------- --------------------------------------
  `OrderID`       `INT`             Primary Key
  `CustomerID`    `INT`             Foreign Key → `Customers.CustomerID`
  `OrderDate`     `DATE`            Date of the order
  `TotalAmount`   `DECIMAL(10,2)`   Total order amount

### 3. 💼 Employees

Stores employee details, department, hire date, and salary.

  Column         Data Type         Description
  -------------- ----------------- ---------------------
  `EmployeeID`   `INT`             Primary Key
  `FirstName`    `VARCHAR(50)`     Employee first name
  `LastName`     `VARCHAR(50)`     Employee last name
  `Department`   `VARCHAR(50)`     Employee department
  `HireDate`     `DATE`            Date of joining
  `Salary`       `DECIMAL(10,2)`   Employee salary

### 🔗 Table Relationship

``` text
Customers
   |
   | CustomerID (Primary Key)
   |
   +--------------------+
                        |
                 Orders.CustomerID
                   (Foreign Key)

Employees
   |
   +-- EmployeeID (Primary Key)
```

`Customers` and `Orders` are connected through `CustomerID`. The
`Employees` table stores employee information separately.

------------------------------------------------------------------------

## 📚 SQL Concepts Covered

    No. SQL Concept             What It Demonstrates
  ----- ----------------------- ----------------------------------------------
     01 `INNER JOIN`            Matching records from two tables
     02 `LEFT JOIN`             All left-table records and matching records
     03 `RIGHT JOIN`            All right-table records and matching records
     04 `UNION` + Joins         Combining left and right join results
     05 Subquery                Finding orders above average amount
     06 Subquery                Finding employees above average salary
     07 `YEAR()` & `MONTH()`    Extracting date parts
     08 `DATEDIFF()`            Calculating days between dates
     09 `DATE_FORMAT()`         Formatting dates
     10 `CONCAT()`              Combining first and last names
     11 `REPLACE()`             Replacing text
     12 `UPPER()` & `LOWER()`   Changing letter case
     13 `TRIM()`                Removing extra spaces
     14 `SUM() OVER()`          Calculating a running total
     15 `RANK() OVER()`         Ranking orders by amount
     16 `CASE WHEN`             Calculating discount categories
     17 `CASE WHEN`             Categorizing employee salaries

------------------------------------------------------------------------

## 🔍 Query Showcase

This project includes **17 practical SQL queries**. Each query is
documented with its purpose, SQL code, and corresponding output
screenshot.

```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🔗 01. INNER JOIN --- Customer Orders`</strong>`{=html}
```{=html}
</summary>
```
Displays each order with the matching customer's name.

``` sql
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.FirstName, c.LastName
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}⬅️ 02. LEFT JOIN --- All Customers and
Orders`</strong>`{=html}
```{=html}
</summary>
```
Displays all customers and their matching orders, including customers
without orders.

``` sql
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}➡️ 03. RIGHT JOIN --- All Orders and
Customers`</strong>`{=html}
```{=html}
</summary>
```
Displays all orders with their corresponding customer names.

``` sql
SELECT o.OrderID, o.TotalAmount,
       c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🔄 04. FULL OUTER JOIN --- Using
UNION`</strong>`{=html}
```{=html}
</summary>
```
Combines `LEFT JOIN` and `RIGHT JOIN` results using `UNION`.

``` sql
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID

UNION

SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}📈 05. Subquery --- Orders Above
Average`</strong>`{=html}
```{=html}
</summary>
```
Finds customers who placed orders above the average order amount.

``` sql
SELECT CustomerID, FirstName, LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount) FROM Orders
    )
);
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}💰 06. Subquery --- Employees Above Average
Salary`</strong>`{=html}
```{=html}
</summary>
```
Finds employees earning more than the average employee salary.

``` sql
SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary) FROM Employees
);
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}📅 07. Date Extraction --- YEAR() and
MONTH()`</strong>`{=html}
```{=html}
</summary>
```
Extracts the year and month from each order date.

``` sql
SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}⏳ 08. Date Difference --- DATEDIFF()`</strong>`{=html}
```{=html}
</summary>
```
Calculates the number of days between the order date and current date.

``` sql
SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🗓️ 09. Date Formatting ---
DATE_FORMAT()`</strong>`{=html}
```{=html}
</summary>
```
Formats order dates as `DD-Mon-YYYY`.

``` sql
SELECT OrderID, OrderDate,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🔗 10. String Concatenation ---
CONCAT()`</strong>`{=html}
```{=html}
</summary>
```
Combines first and last names into a full name.

``` sql
SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🔄 11. String Replacement ---
REPLACE()`</strong>`{=html}
```{=html}
</summary>
```
Replaces `John` with `Jonathan` in the first-name output.

``` sql
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS ReplacedName
FROM Customers;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🔠 12. Case Conversion --- UPPER() and
LOWER()`</strong>`{=html}
```{=html}
</summary>
```
Converts first names to uppercase and last names to lowercase.

``` sql
SELECT CustomerID,
       UPPER(FirstName) AS UpperFirstName,
       LOWER(LastName) AS LowerLastName
FROM Customers;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}✂️ 13. Remove Extra Spaces --- TRIM()`</strong>`{=html}
```{=html}
</summary>
```
Removes leading and trailing spaces from email values.

``` sql
SELECT CustomerID, Email AS OriginalEmail,
       TRIM(Email) AS TrimmedEmail
FROM Customers;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}📊 14. Window Function --- Running
Total`</strong>`{=html}
```{=html}
</summary>
```
Calculates cumulative order amounts in date and order-ID sequence.

``` sql
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
       ) AS RunningTotal
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🏆 15. Window Function --- Order
Ranking`</strong>`{=html}
```{=html}
</summary>
```
Ranks orders from highest to lowest total amount.

``` sql
SELECT OrderID, TotalAmount,
       RANK() OVER (
           ORDER BY TotalAmount DESC
       ) AS OrderRank
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}🏷️ 16. CASE WHEN --- Discount
Calculation`</strong>`{=html}
```{=html}
</summary>
```
Assigns a discount category based on order amount.

``` sql
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500 THEN '5% off'
           ELSE 'No discount'
       END AS DiscountApplied
FROM Orders;
```

```{=html}
</details>
```
```{=html}
<details>
```
```{=html}
<summary>
```
`<strong>`{=html}💼 17. CASE WHEN --- Salary
Categorization`</strong>`{=html}
```{=html}
</summary>
```
Categorizes employee salaries into High, Medium, and Low.

``` sql
SELECT EmployeeID, FirstName, Salary,
       CASE
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;
```

```{=html}
</details>
```

------------------------------------------------------------------------

## 📸 Output Screenshots

The following images document the query outputs in sequence. Keep the
PNG files in the same folder as this README so they display correctly on
GitHub.

  -----------------------------------------------------------------------------
  Query             Screenshot           Query             Screenshot
  ----------------- -------------------- ----------------- --------------------
  01\. INNER JOIN   ![INNER JOIN](1.png) 02\. LEFT JOIN    ![LEFT JOIN](2.png)

  03\. RIGHT JOIN   ![RIGHT JOIN](3.png) 04\. FULL OUTER   ![FULL OUTER
                                         JOIN              JOIN](4.png)

  05\. Orders       ![Orders             06\. Salary       ![Salary
  Subquery          Subquery](5.png)     Subquery          Subquery](6.png)

  07\. YEAR & MONTH ![YEAR MONTH](7.png) 08\. DATEDIFF     ![DATEDIFF](8.png)

  09\. DATE_FORMAT  ![DATE               10\. CONCAT       ![CONCAT](10.png)
                    FORMAT](9.png)                         

  11\. REPLACE      ![REPLACE](11.png)   12\. UPPER &      ![UPPER
                                         LOWER             LOWER](12.png)

  13\. TRIM         ![TRIM](13.png)      14\. Running      ![Running
                                         Total             Total](14.png)

  15\. RANK         ![RANK](15.png)      16\. Discount     ![Discount
                                         CASE              CASE](16.png)

  17\. Salary CASE  ![Salary                               
                    CASE](17.png)                          
  -----------------------------------------------------------------------------

------------------------------------------------------------------------

## 🚀 How to Run the Project

Follow these steps to execute the project in MySQL Workbench:

### Step 1 --- Install and Open MySQL Workbench

Make sure MySQL Server is installed and running. Open MySQL Workbench
and connect to your MySQL server.

### Step 2 --- Open the SQL File

Open the project SQL script:

``` text
Project__2 SQL.sql
```

### Step 3 --- Execute the Script

Click the lightning ⚡ button to execute the SQL script. If the script
contains multiple statements, execute the full script in the intended
order.

### Step 4 --- Verify the Database

Refresh the Schemas panel and confirm that the `DataTransformer`
database and its tables have been created.

### Step 5 --- Run and Check Queries

Execute the queries and compare the result grids with the screenshots in
this README.

> ⚠️ **Important:** The SQL script and screenshot files must be
> available locally. This README documents the project; it does not
> contain the SQL script itself.

------------------------------------------------------------------------

## 📁 Project Files

A suggested GitHub repository layout:

``` text
DataTransformer-SQL-Project/
│
├── Project__2 SQL.sql
├── README.md
│
├── 1.png
├── 2.png
├── 3.png
├── ...
└── 17.png
```

------------------------------------------------------------------------

## 👨‍💻 Author

::: {align="center"}
### ✨ Created & Developed by **Om Jani** ✨

**DataTransformer SQL Project**

*Designed, developed, and documented with curiosity, consistency, and a
passion for learning SQL.*

------------------------------------------------------------------------

⭐ If you found this project useful, consider giving the repository a
**Star**!

**Thank you for visiting!** 🙌
:::
