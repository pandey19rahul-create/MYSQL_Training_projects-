-- Project 1 Data Digger
create database ECommerceStore;
use ECommerceStore;
create table Customer(Customer_ID INT Primary Key auto_increment,Name varchar(200) not null ,Email varchar (200) ,Address varchar(200));
insert into Customer(Name,Email,Address) 
values("Alice","aliceadrewson@gmail.com","California"), 
      ("Robert","sonekichain@gmail.com","jamkoriyapur"),
      ("chunmun","reengladaku@gmail.com","chawannipur"),
      ("charu mandal","carumandal@gmail.com","ranthambour"),
      ("Alice","aliciladuggan@gmail.com","ghunghunapur");
-- Query 1:
select * from Customer;
-- Query 2:
update Customer
set address="rawadabadi jaunpur"
where Customer_ID=2;
-- Query  3
DELETE FROM customer 
WHERE
    Customer_ID = 4;
-- Query 4
SELECT 
    *
FROM
    Customer
WHERE
    name = 'Alice';

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID)
        REFERENCES Customer (Customer_ID),
    OrderDate DATE,
    TotalAmount INT(5)
);
alter table Orders
modify OrderID INT auto_increment;
-- Query 1

insert into  Orders (CustomerID ,
    OrderDate ,
    TotalAmount)
    values 
    (2,"2026-11-21",3000), 
	(1,"2026-11-11",3000),
    (5,"2026-11-1",10000),
    (2,"2026-11-13",1000),
    (3,"2026-11-20",5000);
-- query 1
select * from Orders;

-- Query 2
update  Orders 
set TotalAmount=2000
where OrderID=3;
-- Query 3
delete  from Orders 
where OrderID=2;   
-- Query 4
select * from Orders 
where datediff(curdate(),OrderDate)> 30 ;

-- query 5
select max(TotalAmount) as HighestAmount,min(TotalAmount) as LowestAmount , avg(TotalAmount) as averageAmount from Orders;
create table Product(ProductID int Primary key auto_increment, ProductName varchar(200),Price int ,Stock  int(2));
-- query 1
insert into Product(ProductID, ProductName,Price,Stock) 
values(1,"cloths",200,10),
      (2,"table",3000,5),
      (3,"sofa",10000,3),
      (4,"shampoo",35,50),
      (5,"laptop",48000,12);
show tables;      
select * from Products;
select * from product;      
-- Query 1
select * from Product order by Price desc;      
-- query 2
update product
set Price =150
where ProductID=1;      
-- query 3
delete from Product
where Stock<=0;
set sql_safe_updates=0;
-- query 4
select * from Product 
where Price between 500 and 2000;
select * from Product;
-- query 5
select ProductName,Price,max(Price) over() as Expensive_Product ,min(Price) over() as cheapest_product  from Product;
-- OrderDetailsTable
create table OrderDeatils(OrderDetailID int Primary key auto_increment,
						  OrderID int ,
                          foreign key(OrderID) references Orders(OrderID) ,
                          Quantity int );
select * from Orders;                          
-- Query 1
insert into  Orderdetails(OrderID,ProductID,Quantity,SubTotal) values(3,2,5,15000),(1,1,10,1500),(5,4,12,420),(3,3,13,130000);
-- Query 2
select * from OrderDetails;
-- Query 3

select sum(SubTotal) from OrderDetails; 


-- Query 4
select productID ,count(orderID) order_times from OrderDetails 
group by productID order by count(orderID) desc  limit 3;  

select productID ,count(orderID) order_times from OrderDetails 
group by productID ;