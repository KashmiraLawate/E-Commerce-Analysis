create database EcommerceAnalysis;
use EcommerceAnalysis;
create table 
Customers(Cust_id int primary key,
Customer_name varchar(100),
City varchar(50),
Signup_date date
);

create table Products
(Product_id int primary key,
Product_name varchar(100),
Category varchar(50),
price decimal (10,2)
);

create table orders
(Order_id int primary key,
Order_date date,
status varchar(20)
);

create table Order_Items
(Order_Item_id int,
Quantity int,
Unit_Price decimal(10,2)
);

create table Payments
(Payment_id int,
Payment_Amt decimal(10,2),
Payment_Status varchar(20)
);

alter table Orders
add column Cust_id int;


ALTER TABLE orders
ADD FOREIGN KEY (Cust_id)
REFERENCES Customers(Cust_id);

alter table Order_items
add primary key(order_Item_id);

alter table Order_items
add column Order_id int;

alter table Order_Items
add foreign key(order_id)
references orders(order_id);

alter table Payments
add primary key (Payment_id);

alter table Payments
add column order_id int;

alter table Payments
add foreign key(order_id)
references orders(order_id);

alter table payments
drop column product_id;

alter table order_items
add column product_id int;

alter table Order_items
add foreign key(product_id)
references products(product_id);

show tables;
desc order_items;
desc customers;
desc products;
desc orders;
desc payments;

