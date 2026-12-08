create database DataTransformer;
use DataTransformer;

 create table Customers (
    CustomerID int primary key,
    FirstName varchar(60),
    LastName varchar(50),
    Email varchar(100),
    RegistrationDate date
);

insert into Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) values
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Om', 'jani', '  om1012@email.com  ', '2024-11-19'); 


create table Orders (
    OrderID int primary key,
    CustomerID int,
    OrderDate date,
    TotalAmount decimal(10, 2),
    foreign key (CustomerID) references Customers(CustomerID)
);

insert into Orders (OrderID, CustomerID, OrderDate, TotalAmount) values
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-01', 1200.00), 
(104, 3, '2023-08-05', 600.00);  


create table Employees (
    EmployeeID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Department varchar(50),
    HireDate date,
    Salary decimal(10, 2)
);


insert into Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) values
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Rishit', 'Pandya', 'IT', '2022-05-15', 75000.00);

select o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName
from Orders o inner join Customers c 
on o.CustomerID = c.CustomerID;

select c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
from Customers c left join  Orders o 
on c.CustomerID = o.CustomerID;


select o.OrderID, o.TotalAmount, c.FirstName, c.LastName
from Customers c right join Orders o 
on c.CustomerID = o.CustomerID;


select c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
from Customers c left join Orders o 
on c.CustomerID = o.CustomerID
union
select c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
from Customers c right join Orders o
on c.CustomerID = o.CustomerID;

select CustomerID, FirstName, LastName 
from Customers 
where CustomerID in (
    select CustomerID from Orders 
    where TotalAmount > (select avg(TotalAmount) from Orders)
);


select EmployeeID, FirstName, LastName, Salary 
from Employees 
where Salary > (select avg(Salary) from Employees);


select OrderID, OrderDate, 
       year(OrderDate) as OrderYear, 
       month(OrderDate) as OrderMonth 
from Orders;

select OrderID, OrderDate, 
       datediff(curdate(), OrderDate) as DaysSinceOrder 
from Orders;

select OrderID, OrderDate, 
       date_format(OrderDate, '%d-%b-%Y') as FormattedDate 
from Orders;

select CustomerID,concat(FirstName, ' ', LastName) as FullName 
from Customers;

select CustomerID, FirstName, 
       replace(FirstName, 'John', 'Jonathan') as ReplacedName 
from Customers;

select CustomerID, 
       upper(FirstName) as UpperFirstName, 
       lower(LastName) as LowerLastName 
from Customers;

select CustomerID, Email as OriginalEmail, 
       trim(Email) as TrimmedEmail 
from Customers;

select OrderID, OrderDate, TotalAmount, 
       sum(TotalAmount) over (order by OrderDate, OrderID) as RunningTotal 
from Orders;

select OrderID, TotalAmount, 
       rank() over (order by TotalAmount desc) as OrderRank 
from Orders;

select OrderID, TotalAmount, 
       case 
           when TotalAmount > 1000 then '10% off'
           when TotalAmount > 500 then '5% off'
           else'No discount'
       end as DiscountApplied
from Orders;

select EmployeeID, FirstName, Salary, 
       case 
           when Salary >= 70000 then 'High'
           when Salary >= 50000 then 'Medium'
           else 'Low'
       end as SalaryCategory
from Employees;