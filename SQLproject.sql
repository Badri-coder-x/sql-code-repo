create database mysqlproject;

use mysqlproject;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10 , 2 )
);
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_price DECIMAL(10 , 2 ),
    FOREIGN KEY (product_id)
        REFERENCES Products (product_id)
);

insert into Products values(101,'Laptop', 'Electronics', 500.00);
insert into Products values(102,'Smartphone', 'Electronics', 300.00);
insert into Products values(103,'Headphones', 'Electronics', 30.00);
insert into Products values(104,'Keyboard', 'Electronics', 20.00);
insert into Products values(105,'Mouse', 'Electronics', 15.00);

insert into Sales values(1,101,5, '2024-01-01', 2500.00);
insert into Sales values(2,102,3, '2024-01-02', 900.00);
insert into Sales values(3,103,2, '2024-01-02', 60.00);
insert into Sales values(4,104,4, '2024-01-03', 80.00);
insert into Sales values(5,105,6, '2024-01-03', 90.00);

select * from Products;
select * from Sales;

-- retrieve product name and the total sales revenue for each product

SELECT 
    Products.product_name, Sales.total_price
FROM
    Products
        LEFT JOIN
    Sales ON Products.product_id = Sales.product_id;

-- retrieve product name and the total sales revenue for each product
SELECT 
    Products.product_name, Sales.total_price
FROM
    Products
        LEFT JOIN
    Sales ON Products.product_id = Sales.product_id;

-- rank product based on total sales revenue

SELECT 
    Products.product_name, Sales.total_price
FROM
    (Products
    LEFT JOIN Sales ON Products.product_id = Sales.product_id)
ORDER BY Sales.total_price DESC;

-- calculate the running total revenue for each product category

SELECT 
    category,
    (SELECT 
            SUM(total_price)
        FROM
            Sales AS Total) AS total
FROM
    Products
GROUP BY category;
