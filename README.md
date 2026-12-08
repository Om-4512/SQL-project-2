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




# 📊 DataTransformer SQL Project

This project is built on **MySQL**, where a database named `DataTransformer` is created to perform data transformation and analysis across the **Customers**, **Orders**, and **Employees** tables using various SQL queries (Joins, Subqueries, Date Functions, String Functions, Window Functions, and `CASE` Statements). 🗄️✨

---

## 🏗️ Database & Table Structure

Database Name: **`DataTransformer`**

### 1️⃣ `Customers` Table 👤
Stores customer details and their registration dates:
* `CustomerID` (`INT`, Primary Key)
* `FirstName` (`VARCHAR(60)`)
* `LastName` (`VARCHAR(50)`)
* `Email` (`VARCHAR(100)`)
* `RegistrationDate` (`DATE`)

### 2️⃣ `Orders` Table 🛒
Stores details of orders placed by customers and their total amounts:
* `OrderID` (`INT`, Primary Key)
* `CustomerID` (`INT`, Foreign Key → `Customers.CustomerID`)
* `OrderDate` (`DATE`)
* `TotalAmount` (`DECIMAL(10, 2)`)

### 3️⃣ `Employees` Table 💼
Stores employee details including their department, hire date, and salary:
* `EmployeeID` (`INT`, Primary Key)
* `FirstName` (`VARCHAR(50)`)
* `LastName` (`VARCHAR(50)`)
* `Department` (`VARCHAR(50)`)
* `HireDate` (`DATE`)
* `Salary` (`DECIMAL(10, 2)`)

---

## 🔍 SQL Queries & Proper Outputs (`1.png` to `17.png`) 📸

Below are each of the SQL queries, their corresponding screenshots, and proper output tables in sequential order:

### 1. INNER JOIN 🔗
Joins the `Orders` and `Customers` tables to display the customer's name alongside each matching order.

```sql
SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName
FROM Orders o INNER JOIN Customers c 
ON o.CustomerID = c.CustomerID;
```

**📸 Screenshot (`1.png`):**
![Inner Join Output](1.png)

**📋 Proper Output:**
| OrderID | OrderDate | TotalAmount | FirstName | LastName |
| :--- | :--- | :--- | :--- | :--- |
| 101 | 2023-07-01 | 150.50 | John | Doe |
| 103 | 2023-08-01 | 1200.00 | John | Doe |
| 102 | 2023-07-03 | 200.75 | Jane | Smith |
| 104 | 2023-08-05 | 600.00 | Om | jani |

---

### 2. LEFT JOIN ⬅️
Displays all customers from the `Customers` table along with their respective orders.

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID;
```

**📸 Screenshot (`2.png`):**
![Left Join Output](2.png)

**📋 Proper Output:**
| CustomerID | FirstName | LastName | OrderID | TotalAmount |
| :--- | :--- | :--- | :--- | :--- |
| 1 | John | Doe | 101 | 150.50 |
| 1 | John | Doe | 103 | 1200.00 |
| 2 | Jane | Smith | 102 | 200.75 |
| 3 | Om | jani | 104 | 600.00 |

---

### 3. RIGHT JOIN ➡️
Displays all orders from the `Orders` table along with the corresponding customer names.

```sql
SELECT o.OrderID, o.TotalAmount, c.FirstName, c.LastName
FROM Customers c RIGHT JOIN Orders o 
ON c.CustomerID = o.CustomerID;
```

**📸 Screenshot (`3.png`):**
![Right Join Output](3.png)

**📋 Proper Output:**
| OrderID | TotalAmount | FirstName | LastName |
| :--- | :--- | :--- | :--- |
| 101 | 150.50 | John | Doe |
| 102 | 200.75 | Jane | Smith |
| 103 | 1200.00 | John | Doe |
| 104 | 600.00 | Om | jani |

---

### 4. FULL OUTER JOIN (Using `UNION`) 🔄
Combines `LEFT JOIN` and `RIGHT JOIN` using `UNION` to display the combined data from both tables.

```sql
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c LEFT JOIN Orders o 
ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;
```

**📸 Screenshot (`4.png`):**
![Full Outer Join Output](4.png)

**📋 Proper Output:**
| CustomerID | FirstName | OrderID | TotalAmount |
| :--- | :--- | :--- | :--- |
| 1 | John | 101 | 150.50 |
| 1 | John | 103 | 1200.00 |
| 2 | Jane | Smith | 102 | 200.75 |
| 3 | Om | jani | 104 | 600.00 |

---

### 5. Subquery on `Orders` (Above Average Order Amount) 📈
Retrieves details of customers who placed orders with a total amount greater than the average order amount (`537.81`).

```sql
SELECT CustomerID, FirstName, LastName 
FROM Customers 
WHERE CustomerID IN (
    SELECT CustomerID FROM Orders 
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);
```

**📸 Screenshot (`5.png`):**
![Orders Subquery Output](5.png)

**📋 Proper Output:**
| CustomerID | FirstName | LastName |
| :--- | :--- | :--- |
| 1 | John | Doe |
| 3 | Om | jani |

---

### 6. Subquery on `Employees` (Above Average Salary) 💰
Displays details of employees earning a salary higher than the average salary (`60,000.00`).

```sql
SELECT EmployeeID, FirstName, LastName, Salary 
FROM Employees 
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
```

**📸 Screenshot (`6.png`):**
![Employees Subquery Output](6.png)

**📋 Proper Output:**
| EmployeeID | FirstName | LastName | Salary |
| :--- | :--- | :--- | :--- |
| 3 | Rishit | Pandya | 75000.00 |

---

### 7. Date Extraction (`YEAR` & `MONTH`) 📅
Extracts the year and month separately from `OrderDate`.

```sql
SELECT OrderID, OrderDate, 
       YEAR(OrderDate) AS OrderYear, 
       MONTH(OrderDate) AS OrderMonth 
FROM Orders;
```

**📸 Screenshot (`7.png`):**
![Year and Month Output](7.png)

**📋 Proper Output:**
| OrderID | OrderDate | OrderYear | OrderMonth |
| :--- | :--- | :--- | :--- |
| 101 | 2023-07-01 | 2023 | 7 |
| 102 | 2023-07-03 | 2023 | 7 |
| 103 | 2023-08-01 | 2023 | 8 |
| 104 | 2023-08-05 | 2023 | 8 |

---

### 8. Date Difference (`DATEDIFF`) ⏳
Calculates the total number of days elapsed between the current date (`CURDATE()`) and `OrderDate`.

```sql
SELECT OrderID, OrderDate, 
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder 
FROM Orders;
```

**📸 Screenshot (`8.png`):**
![DateDiff Output](8.png)

**📋 Proper Output:**
| OrderID | OrderDate | DaysSinceOrder |
| :--- | :--- | :--- |
| 101 | 2023-07-01 | 1256 |
| 102 | 2023-07-03 | 1254 |
| 103 | 2023-08-01 | 1225 |
| 104 | 2023-08-05 | 1221 |

---

### 9. Date Formatting (`DATE_FORMAT`) 🗓️
Formats `OrderDate` into the `DD-Mon-YYYY` format.

```sql
SELECT OrderID, OrderDate, 
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate 
FROM Orders;
```

**📸 Screenshot (`9.png`):**
![Date Format Output](9.png)

**📋 Proper Output:**
| OrderID | OrderDate | FormattedDate |
| :--- | :--- | :--- |
| 101 | 2023-07-01 | 01-Jul-2023 |
| 102 | 2023-07-03 | 03-Jul-2023 |
| 103 | 2023-08-01 | 01-Aug-2023 |
| 104 | 2023-08-05 | 05-Aug-2023 |

---

### 10. String Concatenation (`CONCAT`) 🔗👤
Combines `FirstName` and `LastName` to create the customer's full name (`FullName`).

```sql
SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName 
FROM Customers;
```

**📸 Screenshot (`10.png`):**
![Concat Output](10.png)

**📋 Proper Output:**
| CustomerID | FullName |
| :--- | :--- |
| 1 | John Doe |
| 2 | Jane Smith |
| 3 | Om jani |

---

### 11. String Replacement (`REPLACE`) 🔄✍️
Replaces `'John'` with `'Jonathan'` in the `FirstName` column.

```sql
SELECT CustomerID, FirstName, 
       REPLACE(FirstName, 'John', 'Jonathan') AS ReplacedName 
FROM Customers;
```

**📸 Screenshot (`11.png`):**
![Replace Output](11.png)

**📋 Proper Output:**
| CustomerID | FirstName | ReplacedName |
| :--- | :--- | :--- |
| 1 | John | Jonathan |
| 2 | Jane | Jane |
| 3 | Om | Om |

---

### 12. Case Conversion (`UPPER` & `LOWER`) 🔠🔡
Converts `FirstName` to UPPERCASE and `LastName` to lowercase.

```sql
SELECT CustomerID, 
       UPPER(FirstName) AS UpperFirstName, 
       LOWER(LastName) AS LowerLastName 
FROM Customers;
```

**📸 Screenshot (`12.png`):**
![Upper and Lower Output](12.png)

**📋 Proper Output:**
| CustomerID | UpperFirstName | LowerLastName |
| :--- | :--- | :--- |
| 1 | JOHN | doe |
| 2 | JANE | smith |
| 3 | OM | jani |

---

### 13. Trimming Extra Spaces (`TRIM`) ✂️📧
Removes leading and trailing extra whitespace from the `Email` column.

```sql
SELECT CustomerID, Email AS OriginalEmail, 
       TRIM(Email) AS TrimmedEmail 
FROM Customers;
```

**📸 Screenshot (`13.png`):**
![Trim Output](13.png)

**📋 Proper Output:**
| CustomerID | OriginalEmail | TrimmedEmail |
| :--- | :--- | :--- |
| 1 | john.doe@email.com | john.doe@email.com |
| 2 | jane.smith@email.com | jane.smith@email.com |
| 3 | `  om1012@email.com  ` | om1012@email.com |

---

### 14. Window Function: Running Total (`SUM() OVER`) 📊➕
Calculates the cumulative sum (`RunningTotal`) of `TotalAmount` ordered by `OrderDate` and `OrderID`.

```sql
SELECT OrderID, OrderDate, TotalAmount, 
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal 
FROM Orders;
```

**📸 Screenshot (`14.png`):**
![Running Total Output](14.png)

**📋 Proper Output:**
| OrderID | OrderDate | TotalAmount | RunningTotal |
| :--- | :--- | :--- | :--- |
| 101 | 2023-07-01 | 150.50 | 150.50 |
| 102 | 2023-07-03 | 200.75 | 351.25 |
| 103 | 2023-08-01 | 1200.00 | 1551.25 |
| 104 | 2023-08-05 | 600.00 | 2151.25 |

---

### 15. Window Function: Order Ranking (`RANK() OVER`) 🏆🔢
Assigns a rank (`OrderRank`) to each order based on `TotalAmount` in descending order.

```sql
SELECT OrderID, TotalAmount, 
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank 
FROM Orders;
```

**📸 Screenshot (`15.png`):**
![Order Rank Output](15.png)

**📋 Proper Output:**
| OrderID | TotalAmount | OrderRank |
| :--- | :--- | :--- |
| 103 | 1200.00 | 1 |
| 104 | 600.00 | 2 |
| 102 | 200.75 | 3 |
| 101 | 150.50 | 4 |

---

### 16. Conditional Logic: Discount Calculation (`CASE WHEN`) 🏷️💸
Determines the discount category based on the order amount (`10% off` for `> 1000`, `5% off` for `> 500`, and `No discount` otherwise).

```sql
SELECT OrderID, TotalAmount, 
       CASE 
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500 THEN '5% off'
           ELSE 'No discount'
       END AS DiscountApplied
FROM Orders;
```

**📸 Screenshot (`16.png`):**
![Discount Applied Output](16.png)

**📋 Proper Output:**
| OrderID | TotalAmount | DiscountApplied |
| :--- | :--- | :--- |
| 101 | 150.50 | No discount |
| 102 | 200.75 | No discount |
| 103 | 1200.00 | 10% off |
| 104 | 600.00 | 5% off |

---

### 17. Conditional Logic: Salary Categorization (`CASE WHEN`) 💼💵
Categorizes employees into `High`, `Medium`, or `Low` salary tiers based on their `Salary`.

```sql
SELECT EmployeeID, FirstName, Salary, 
       CASE 
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;
```

**📸 Screenshot (`17.png`):**
![Salary Category Output](17.png)

**📋 Proper Output:**
| EmployeeID | FirstName | Salary | SalaryCategory |
| :--- | :--- | :--- | :--- |
| 1 | Mark | 50000.00 | Medium |
| 2 | Susan | 55000.00 | Medium |
| 3 | Rishit | 75000.00 | High |

---

## 🚀 How to Run This Project

1. Open **MySQL Workbench** or any MySQL client. 🖥️
2. Open and execute the `Project__2 SQL.sql` file. ▶️
3. Once the `DataTransformer` database and tables are created, verify the results of each query. ✅
