# 📊 DataTransformer SQL Project

આ પ્રોજેક્ટ **MySQL** આધારિત છે, જેમાં `DataTransformer` નામનો ડેટાબેઝ બનાવીને **Customers**, **Orders**, અને **Employees** ટેબલ્સ પર વિવિધ પ્રકારની SQL ક્વેરીઝ (Joins, Subqueries, Date Functions, String Functions, Window Functions, અને `CASE` Statements) નો ઉપયોગ કરીને ડેટા ટ્રાન્સફોર્મેશન અને એનાલિસિસ કરવામાં આવ્યું છે. 🗄️✨

---

## 🏗️ Database & Table Structure

ડેટાબેઝનું નામ: **`DataTransformer`**

### 1️⃣ `Customers` Table 👤
ગ્રાહકોની વિગતો અને રજીસ્ટ્રેશનની તારીખ સાચવે છે:
* `CustomerID` (`INT`, Primary Key)
* `FirstName` (`VARCHAR(60)`)
* `LastName` (`VARCHAR(50)`)
* `Email` (`VARCHAR(100)`)
* `RegistrationDate` (`DATE`)

### 2️⃣ `Orders` Table 🛒
ગ્રાહકો દ્વારા કરવામાં આવેલા ઓર્ડર્સ અને તેની કુલ રકમની માહિતી સાચવે છે:
* `OrderID` (`INT`, Primary Key)
* `CustomerID` (`INT`, Foreign Key → `Customers.CustomerID`)
* `OrderDate` (`DATE`)
* `TotalAmount` (`DECIMAL(10, 2)`)

### 3️⃣ `Employees` Table 💼
કર્મચારીઓના વિભાગ, જોડાવાની તારીખ અને પગારની વિગતો સાચવે છે:
* `EmployeeID` (`INT`, Primary Key)
* `FirstName` (`VARCHAR(50)`)
* `LastName` (`VARCHAR(50)`)
* `Department` (`VARCHAR(50)`)
* `HireDate` (`DATE`)
* `Salary` (`DECIMAL(10, 2)`)

---

## 🔍 SQL Queries & Proper Outputs (`1.png` to `17.png`) 📸

નીચે દરેક SQL ક્વેરી, તેનો સ્ક્રીનશૉટ અને સાચું આઉટપુટ ટેબલ ક્રમબદ્ધ રીતે આપવામાં આવ્યા છે:

### 1. INNER JOIN 🔗
`Orders` અને `Customers` ટેબલને જોડીને દરેક ઓર્ડરની સામે ગ્રાહકનું નામ દર્શાવે છે.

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
`Customers` ટેબલના તમામ ગ્રાહકો અને તેમના સંબંધિત ઓર્ડર્સ દર્શાવે છે.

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
`Orders` ટેબલના તમામ ઓર્ડર્સ અને તેની સામે ગ્રાહકનું નામ દર્શાવે છે.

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
`LEFT JOIN` અને `RIGHT JOIN` ને `UNION` દ્વારા જોડીને બંને ટેબલનો સંયુક્ત ડેટા દર્શાવે છે.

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
સરેરાશ ઓર્ડર રકમ (`537.81`) કરતાં વધુ રકમના ઓર્ડર કરનાર ગ્રાહકોની માહિતી આપે છે.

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
સરેરાશ પગાર (`60,000.00`) કરતાં વધુ પગાર મેળવતા કર્મચારીની વિગતો દર્શાવે છે.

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
`OrderDate` માંથી વર્ષ અને મહિનો અલગ તારવે છે.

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
આજની તારીખ (`CURDATE()`) અને `OrderDate` વચ્ચેના કુલ દિવસોની ગણતરી કરે છે.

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
`OrderDate` ને `DD-Mon-YYYY` ફોર્મેટમાં રૂપાંતરિત કરે છે.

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
`FirstName` અને `LastName` ને જોડીને ગ્રાહકનું પૂરું નામ (`FullName`) બનાવે છે.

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
`FirstName` માં જ્યાં `'John'` હોય ત્યાં `'Jonathan'` થી બદલે છે.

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
`FirstName` ને UPPERCASE માં અને `LastName` ને lowercase માં રૂપાંતરિત કરે છે.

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
`Email` કોલમમાંથી આગળ અને પાછળ રહેલી વધારાની ખાલી જગ્યાઓ (whitespace) દૂર કરે છે.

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
`OrderDate` અને `OrderID` ના ક્રમમાં કુલ રકમનો સંચિત સરવાળો (`RunningTotal`) ગણે છે.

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
`TotalAmount` ના ઉતરતા ક્રમ મુજબ દરેક ઓર્ડરને રેન્ક (`OrderRank`) આપે છે.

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
ઓર્ડરની રકમ મુજબ ડિસ્કાઉન્ટ કેટેગરી નક્કી કરે છે (`> 1000` માટે `10% off`, `> 500` માટે `5% off`, બાકી `No discount`).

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
કર્મચારીઓના પગાર મુજબ `High`, `Medium`, અથવા `Low` કેટેગરી નક્કી કરે છે.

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

1. **MySQL Workbench** અથવા કોઈપણ MySQL ક્લાયન્ટ ઓપન કરો. 🖥️
2. `Project__2 SQL.sql` ફાઈલ ઓપન કરીને રન કરો. ▶️
3. `DataTransformer` ડેટાબેઝ બની ગયા બાદ દરેક ક્વેરીનું પરિણામ ચકાસો. ✅