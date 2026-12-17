-- Data Tranformer
create database DataTransformer;
use DataTransformer;
create 
	table 
		Customer
        (
        CustomerID int primary key auto_increment,
        FirstName varchar(50),
        LastName varchar(50),
        Email varchar(50) unique,
        RegistrationDate date not null);
insert into Customer
			(FirstName,
			 LastName,
             Email,
             RegistrationDate)
values
	("John",
     "Doe",
     "john.doe@email.com",
     "2022-03-15"),
     ("Jane",
     "Smith",
     "jane.smith@email.com",
     "2021-11-02");         

Create 
	table 
		Employees
        (
        EmployeeID int primary key auto_increment,
        FirstName varchar(50),
        LastName  varchar(50), 
        Department varchar(50), 
        HireDate date not null,
        Salary int not null);
insert into Employees(FirstName,LastName,Department,HireDate,Salary)
values("Mark","Johnson","Sales","2020-01-15",50000.00),("Susan","Lee","HR","2021-03-20",55000.00);        

create table Orders
		(OrderID int primary key auto_increment,
        CustomerID int ,
        foreign key(CustomerID) references Customer(CustomerID),
        OrderDate date,
        TotalAmount int);
set foreign_key_checks=0;
set foreign_key_checks=1;
insert into Orders(OrderID,CustomerID,OrderDate,TotalAmount)values(101,1,"2023-07-01","150.50"),(102,2,"2023-07-03",200.75) ;       


-- Query 1
select 
	o.orderID,
	o.OrderDate,
    c.customerID,
    concat(c.firstname," ", c.LastName) as full_name 
from 
	Orders o 
join 
	customer c 
on o.customerID=c.customerID;
-- Query 2
select 
	c.customerID,
    concat(c.FirstName," ",Lastname) as full_name,
    o.orderID,o.OrderDate
from 
	Customer c
left join
	Orders o
on 
	o.customerID=c.customerID;
    
-- query 3
select 
	o.orderID,
    o.OrderDate,
    c.customerID,
    concat(c.firstName," ",c.LastName) as full_name
from 
	Customer c
right join 
	Orders o
on
	o.customerID=c.customerID;


-- query 4    
	
select 
	o.orderID,
    o.OrderDate,
    c.customerID,
    concat(c.firstName," ",c.LastName) as full_name
from 
	Customer c
left join
	Orders o
on 
	o.customerID=c.customerID
union
select 
	o.orderID,
    o.OrderDate,
    c.customerID,
    concat(c.firstName," ",c.LastName) as full_name
from 
	Customer c
right join 
	Orders o
on
	o.customerID=c.customerID;
-- Query 5
select  
	concat(c.FirstName," ",c.Lastname) fullName,
    o.orderID, 
    o.TotalAmount 
from 
	orders o  
join 
	Customer c 
on 
	c.customerID=o.customerID 
where 
	o.TotalAmount>(
    select 
		avg(TotalAmount)
	from 
		Orders);
-- Query 6
select * from employees;
select 
	EmployeeID,
    concat(FirstName, " ",LastName) Full_name,
    Department,
    salary 
from 
	Employees
where 
	salary>(
		select 
			avg(salary) 
		from 
			Employees );
-- query 7
select 
	OrderDate,
	year(OrderDate) year ,
    month(OrderDate) month
from 
	Orders	;
-- Query 8    
select 
	timestampdiff(day,orderdate,curdate()) as NoOfDays
from 
	Orders;    
-- Query 9
select 
	date_format(OrderDate,"%d-%m-%Y") "DD-MM-YYYY"
from
	Orders;
    
-- query 10
select 
		concat(FirstName," ",LastName) as full_name
from Employees;        
-- query 11
select replace (FirstName, "Mark","Markeshwer") changed_name
from Employees;
-- query 12
select upper(FirstName) FirstName, lower(LastName) Lastname from Employees;
-- query 13
select trim(email)  as emaIL from Customer;
-- Query 14
select * from Orders;
select 
	orderID,
    CustomerID,
    OrderDate,
    TotalAmount,
    sum(TotalAmount)over()
from     Orders;
-- Query 15
select 
	OrderID,
    CustomerID,
    OrderDate,
    TotalAmount,
    rank()over(order by TotalAmount)
from Orders    ;
-- Query 16
select 
	OrderID,
	OrderDate,
    TotalAmount ,
case
	when TotalAmount >1000 then  "10% off" 
    when TotalAmount>500 then  " 5% off"
    else " No Discount"
end 
	as Discount
from Orders;
-- query 17
select 
EmployeeID, FirstName, LastName, Department, HireDate, Salary,
CASE
	WHEN SALARY >=55000  THEN "HIGH"
    WHEN SALARY >=30000 THEN "Medium"
    else "Low"
end  as salary_grade   
from
		EMPLOYEES;
    