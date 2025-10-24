-- Create the Products table
create database pratice;
use pratice;

CREATE TABLE Products (
    ProductID INT,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO Products (ProductID, ProductName, Price) VALUES
(1, 'Laptop', 65000),
(2, 'Mouse', 800),
(3, 'Keyboard', 1500),
(4, 'Monitor', 12000),
(5, 'Printer', 9000);

-- ❓ Question:
-- Find the products that have a price higher than the average price of all products.

select  Price
from Products
where price > ( select round(avg(Price)) as avgprice from Products);


select productid,avg(price) over() from products;


-- rank product based on their amount of sales

select productid, productname,price,rank()  over(order by price desc) from products;


select 190000> any(select price from products);

select 65700>1500;