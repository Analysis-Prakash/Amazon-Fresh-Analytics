CREATE DATABASE amazon;
USE amazon; 

create table amazon.customers(
customerid varchar(100) primary key,
name varchar (100),
age int,
gender varchar(100),
city varchar(100),
state varchar (100),
country varchar (100),
sigunpdate date,
primeMember varchar(100)
);


select * from amazon.customers;



create table amazon.suppliers(
supplierID varchar(36) primary key,
supplierName varchar(150),
contactPerson varchar(100),
phone varchar(30),
city varchar(30),
state varchar(50)
); 

select * from amazon.suppliers;

create table amazon.prodcuts(
prodcutID VARCHAR (36) primary key,
prodcutName varchar(150),
category varchar(50),
subcategory varchar(50),
priceperunit decimal(10,2),
stockquantity int,
supplierID varchar(36)
);
 
 select *from amazon.prodcuts;
 
 
create table amazon.orders(
orderID varchar (36) primary key,
customerID VARCHAR(36),
oderDate date,
oderAmount decimal (10,2),
deliveryfee decimal(10,2),
discountApplied decimal(10,2),
constraint fk_oders_customer foreign key(customerID)references customers(customerID)
);
select *from amazon.orders;


create table amazon.order_details(
orderDetailID INT auto_increment primary key,
orderID VARCHAR(36),
productID varchar(36),
quantity int,
unitprice decimal(10,2),
discount decimal(10,2),
constraint fk_od_order foreign key(orderID)references orders(orderID)

);
 
 select count(*)from amazon.order_details;
 
 create table amazon.reviews(
reviewID varchar(36)primary key,
customerID varchar(36),
prodcutID varchar(36),
rating int,
reviewtext text,
reviewDate date,
constraint fk_review_customer foreign key(customerID)references customers(customerID)

);

#Task 3: Write a query to:
# Retrieve all customers from a specific city

select * from amazon.customers; 

select * from amazon.customers
where city ='South Georgechester';

# Fetch all products under the "Fruits" category.

select * from amazon.products
where category ='Fruits';

#Data Manipulation Language (DML)
# Task 5: Insert 3 new rows into the Products table using INSERT statements.
select *from amazon.products;
insert into  amazon.products(productID,productName,Category,priceperunit,stockquantity,supplierID) 
	values (101,"Apple","fruits",100,11,123),
	(102,"Banana","fruits",200,22,456),
	(103,"Milk","dairy",300,33,789);

select *from amazon.products;


#Task 6: Update the stock quantity of a product where ProductID matches a specific ID.
 
 set sql_safe_updates=0;
UPDATE amazon.Products
SET StockQuantity = 127
WHERE ProductID =111;

#Task 7: Delete a supplier from the Suppliers table where their city matches a specific value.
DELETE FROM amazon.Suppliers
WHERE City = 'south Ana';

select *from amazon.Suppliers;

#Task 8: Use SQL constraints to:
#Add a CHECK constraint to ensure that ratings in the Reviews table are between 1 and 5
 
 ALTER TABLE amazon.Reviews
ADD CONSTRAINT Rating 
CHECK (rating BETWEEN 1 AND 5);

select *from amazon.reviews;

#Add a DEFAULT constraint for the PrimeMember column in the Customers table (default value: "No")

ALTER TABLE amazon.Customers
MODIFY COLUMN PrimeMember VARCHAR(3)
NOT NULL DEFAULT 'No';
select * from amazon.customers;

#Task 9: Write queries using:
# WHERE clause to find orders placed after 2024-01-01.
select * from amazon.orders;

select*from amazon.orders where oderdate > '2024-01-01';

#HAVING clause to list products with average ratings greater than 4

SELECT  ProductID, AVG(Rating) AS AverageRating
FROM amazon.Reviews
GROUP BY  ProductID
HAVING AVG(Rating) > 4;

SELECT * FROM amazon.reviews ;


#GROUP BY and ORDER BY clauses to rank products by total sales.

SELECT od.ProductID, SUM(od.Quantity * od.unitPrice) AS TotalSales
FROM amazon.Order_details as od 
GROUP BY od.ProductID
ORDER BY TotalSales DESC;
    
#Task 10: Identifying High-Value Customers

#Calculate each customer's total spending.

SELECT CustomerID, SUM(oderAmount) AS TotalSpending
FROM amazon.Orders
GROUP BY CustomerID; 

#Rank customers based on their spending.
SELECT 
    CustomerID, 
    SUM(oderAmount) AS TotalSpending,
    RANK() OVER (ORDER BY SUM(oderAmount) DESC) AS CustomerRank
FROM amazon.Orders
GROUP BY CustomerID; 

#Identify customers who have spent more than ₹5,000.

SELECT CustomerID, SUM(oderAmount) AS TotalSpending
FROM amazon.Orders
GROUP BY CustomerID
HAVING SUM(oderAmount) > 5000;

#Task 11: Use SQL to:

#Join the Orders and OrderDetails tables to calculate total revenue per order.

SELECT O.OrderID,
       SUM(od.Quantity * od.unitPrice) AS TotalRevenue
FROM amazon.Orders O
JOIN Order_Details OD
ON O.OrderID = OD.OrderID
GROUP BY O.OrderID;

# Identify customers who placed the most orders in a specific time period.

SELECT 
    CustomerID,
    COUNT(OrderID) AS TotalOrders
FROM amazon.Orders
WHERE OderDate BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY CustomerID
ORDER BY TotalOrders DESC;

#Find the supplier with the most products in stock.

SELECT SupplierID,
       SUM(StockQuantity) AS TotalStock
FROM amazon.Products
GROUP BY SupplierID
ORDER BY TotalStock DESC;

#Task 12: Normalize the Products table to 3NF:
# Separate product categories and subcategories into a new table

CREATE VIEW Category_SubCategory AS
SELECT DISTINCT 
    Category,
    SubCategory
FROM products;
select *from amazon. Category_SubCategory;



#Task 13: Write a subquery to:

#Identify the top 3 products based on sales revenue.

SELECT ProductID, TotalRevenue
FROM (
    SELECT ProductID,
           SUM(Quantity * unitPrice) AS TotalRevenue
    FROM amazon.Order_details
    GROUP BY ProductID
) AS ProductSales
ORDER BY TotalRevenue DESC
LIMIT 3;

#Find customers who haven’t placed any orders yet.

SELECT CustomerID, Name
FROM Customers
WHERE CustomerID NOT IN (
    SELECT CustomerID
    FROM amazon.Orders
);

#Task 14: Provide actionable insights:
#Which cities have the highest concentration of Prime members?

SELECT City,
       COUNT(CustomerID) AS PrimeMembers
FROM amazon.Customers
WHERE PrimeMember = 'Yes'
GROUP BY City
ORDER BY PrimeMembers DESC;

#What are the top 3 most frequently ordered categories?

SELECT P.Category,
       COUNT(OD.ProductID) AS OrderCount
FROM amazon.Order_Details OD
JOIN Products P
ON OD.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY OrderCount DESC
LIMIT 3;
