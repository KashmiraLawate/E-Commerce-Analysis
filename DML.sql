use ecommerceanalysis;
show tables;

alter table customers
add column email varchar(100);

alter table customers
add constraint unique key (email);

desc customers;

alter table order_items
add constraint uq_order_product
unique key (order_id,Product_id);

insert into Customers (
Cust_id,Customer_name,City,Signup_date,email
)values
(1, 'Rahul Sharma', 'Mumbai', '2025-01-15', 'rahul.sharma@gmail.com'),
(2, 'Priya Patel', 'Pune', '2025-02-20', 'priya.patel@gmail.com'),
(3, 'Amit Verma', 'Delhi', '2025-03-10', 'amit.verma@gmail.com'),
(4, 'Sneha Reddy', 'Hyderabad', '2025-04-05', 'sneha.reddy@gmail.com'),
(5, 'Arjun Mehta', 'Ahmedabad', '2025-01-25', 'arjun.mehta@gmail.com'),
(6, 'Neha Singh', 'Jaipur', '2025-02-12', 'neha.singh@gmail.com'),
(7, 'Vikram Joshi', 'Bengaluru', '2025-03-18', 'vikram.joshi@gmail.com'),
(8, 'Ananya Iyer', 'Chennai', '2025-04-22', 'ananya.iyer@gmail.com'),
(9, 'Karan Malhotra', 'Chandigarh', '2025-05-14', 'karan.malhotra@gmail.com'),
(10, 'Pooja Nair', 'Kochi', '2025-06-01', 'pooja.nair@gmail.com'),
(11, 'Rohit Gupta', 'Lucknow', '2025-01-30', 'rohit.gupta@gmail.com'),
(12, 'Kavya Desai', 'Surat', '2025-02-28', 'kavya.desai@gmail.com'),
(13, 'Siddharth Rao', 'Visakhapatnam', '2025-03-05', 'siddharth.rao@gmail.com'),
(14, 'Meera Kapoor', 'Kolkata', '2025-04-17', 'meera.kapoor@gmail.com'),
(15, 'Aditya Kulkarni', 'Nagpur', '2025-05-09', 'aditya.kulkarni@gmail.com'),
(16, 'Ishita Banerjee', 'Bhopal', '2025-06-15', 'ishita.banerjee@gmail.com'),
(17, 'Varun Chawla', 'Indore', '2025-01-08', 'varun.chawla@gmail.com'),
(18, 'Riya Shah', 'Vadodara', '2025-02-16', 'riya.shah@gmail.com'),
(19, 'Manish Yadav', 'Patna', '2025-03-25', 'manish.yadav@gmail.com'),
(20, 'Divya Menon', 'Thiruvananthapuram', '2025-04-30', 'divya.menon@gmail.com'),
(21, 'Akash Mishra', 'Kanpur', '2025-05-20', 'akash.mishra@gmail.com'),
(22, 'Simran Kaur', 'Amritsar', '2025-06-10', 'simran.kaur@gmail.com'),
(23, 'Nikhil Shetty', 'Mysuru', '2025-01-19', 'nikhil.shetty@gmail.com'),
(24, 'Tanvi Ghosh', 'Guwahati', '2025-02-25', 'tanvi.ghosh@gmail.com'),
(25, 'Saurabh Jain', 'Noida', '2025-03-14', 'saurabh.jain@gmail.com'),
(26, 'Ayesha Khan', 'Bengaluru', '2025-04-12', 'ayesha.khan@gmail.com'),
(27, 'Harsh Agarwal', 'Gurugram', '2025-05-25', 'harsh.agarwal@gmail.com'),
(28, 'Nandini Pillai', 'Coimbatore', '2025-06-20', 'nandini.pillai@gmail.com'),
(29, 'Devansh Soni', 'Rajkot', '2025-07-05', 'devansh.soni@gmail.com'),
(30, 'Shreya Mukherjee', 'Nashik', '2025-07-18', 'shreya.mukherjee@gmail.com');

select*from Customers;

desc products;

INSERT INTO products (Product_id, Product_name, Category, price)
VALUES
(1, 'Wireless Mouse', 'Electronics', 599.00),
(2, 'Bluetooth Headphones', 'Electronics', 1499.00),
(3, 'Laptop', 'Electronics', 55999.00),
(4, 'Smartphone', 'Electronics', 24999.00),
(5, 'USB Cable', 'Electronics', 199.00),
(6, 'Mechanical Keyboard', 'Electronics', 2499.00),
(7, 'Smart Watch', 'Electronics', 3999.00),
(8, 'Power Bank', 'Electronics', 1299.00),
(9, 'LED Monitor', 'Electronics', 8999.00),
(10, 'Webcam', 'Electronics', 1799.00),
(11, 'Cotton T-Shirt', 'Clothing', 499.00),
(12, 'Blue Jeans', 'Clothing', 1299.00),
(13, 'Running Shoes', 'Footwear', 2499.00),
(14, 'Leather Wallet', 'Accessories', 799.00),
(15, 'Backpack', 'Accessories', 1599.00),
(16, 'Sunglasses', 'Accessories', 999.00),
(17, 'Wrist Watch', 'Accessories', 2999.00),
(18, 'Formal Shirt', 'Clothing', 1199.00),
(19, 'Casual Jacket', 'Clothing', 2799.00),
(20, 'Sports Socks', 'Clothing', 299.00),
(21, 'Coffee Maker', 'Home Appliances', 3499.00),
(22, 'Electric Kettle', 'Home Appliances', 1499.00),
(23, 'Mixer Grinder', 'Home Appliances', 3299.00),
(24, 'Table Lamp', 'Home Decor', 899.00),
(25, 'Bedsheet Set', 'Home Furnishing', 1799.00),
(26, 'Water Bottle', 'Kitchenware', 399.00),
(27, 'Non-Stick Pan', 'Kitchenware', 999.00),
(28, 'Office Chair', 'Furniture', 6499.00),
(29, 'Notebook Set', 'Stationery', 249.00),
(30, 'Desk Organizer', 'Stationery', 499.00);

SELECT * FROM products;

desc orders;

INSERT INTO orders (Order_id, Order_date, Status, Cust_id)
VALUES
(1, '2025-01-20', 'Delivered', 1),
(2, '2025-02-25', 'Shipped', 2),
(3, '2025-03-15', 'Processing', 3),
(4, '2025-04-10', 'Delivered', 4),
(5, '2025-01-28', 'Pending', 5),
(6, '2025-02-18', 'Delivered', 6),
(7, '2025-03-22', 'Shipped', 7),
(8, '2025-04-25', 'Cancelled', 8),
(9, '2025-05-17', 'Delivered', 9),
(10, '2025-06-05', 'Processing', 10),
(11, '2025-02-02', 'Delivered', 11),
(12, '2025-03-02', 'Shipped', 12),
(13, '2025-03-30', 'Pending', 13),
(14, '2025-04-20', 'Delivered', 14),
(15, '2025-05-12', 'Processing', 15),
(16, '2025-06-18', 'Delivered', 16),
(17, '2025-01-12', 'Cancelled', 17),
(18, '2025-02-20', 'Shipped', 18),
(19, '2025-03-28', 'Delivered', 19),
(20, '2025-05-02', 'Pending', 20),
(21, '2025-05-23', 'Delivered', 21),
(22, '2025-06-12', 'Processing', 22),
(23, '2025-01-25', 'Shipped', 23),
(24, '2025-02-28', 'Delivered', 24),
(25, '2025-03-18', 'Cancelled', 25),
(26, '2025-04-15', 'Delivered', 26),
(27, '2025-05-28', 'Shipped', 27),
(28, '2025-06-22', 'Processing', 28),
(29, '2025-07-10', 'Delivered', 29),
(30, '2025-07-20', 'Pending', 30);

SELECT * FROM orders;

desc order_items;

INSERT INTO order_items (Order_Item_id, Quantity, Unit_Price, Order_id, Product_id)
VALUES
(1, 2, 599.00, 1, 1),
(2, 1, 1499.00, 2, 2),
(3, 1, 55999.00, 3, 3),
(4, 2, 24999.00, 4, 4),
(5, 3, 199.00, 5, 5),
(6, 1, 2499.00, 6, 6),
(7, 2, 3999.00, 7, 7),
(8, 1, 1299.00, 8, 8),
(9, 1, 8999.00, 9, 9),
(10, 2, 1799.00, 10, 10),
(11, 3, 499.00, 11, 11),
(12, 1, 1299.00, 12, 12),
(13, 1, 2499.00, 13, 13),
(14, 2, 799.00, 14, 14),
(15, 1, 1599.00, 15, 15),
(16, 2, 999.00, 16, 16),
(17, 1, 2999.00, 17, 17),
(18, 2, 1199.00, 18, 18),
(19, 1, 2799.00, 19, 19),
(20, 4, 299.00, 20, 20),
(21, 1, 3499.00, 21, 21),
(22, 2, 1499.00, 22, 22),
(23, 1, 3299.00, 23, 23),
(24, 2, 899.00, 24, 24),
(25, 1, 1799.00, 25, 25),
(26, 3, 399.00, 26, 26),
(27, 2, 999.00, 27, 27),
(28, 1, 6499.00, 28, 28),
(29, 5, 249.00, 29, 29),
(30, 2, 499.00, 30, 30);

SELECT * FROM order_items;

desc payments;

INSERT INTO payments (Payment_id, Payment_Amt, Payment_Status, Order_id)
VALUES
(1, 1198.00, 'Completed', 1),
(2, 1499.00, 'Completed', 2),
(3, 55999.00, 'Pending', 3),
(4, 49998.00, 'Completed', 4),
(5, 597.00, 'Completed', 5),
(6, 2499.00, 'Completed', 6),
(7, 7998.00, 'Completed', 7),
(8, 1299.00, 'Failed', 8),
(9, 8999.00, 'Completed', 9),
(10, 3598.00, 'Pending', 10),
(11, 1497.00, 'Completed', 11),
(12, 1299.00, 'Completed', 12),
(13, 2499.00, 'Failed', 13),
(14, 1598.00, 'Completed', 14),
(15, 1599.00, 'Pending', 15),
(16, 1998.00, 'Completed', 16),
(17, 2999.00, 'Refunded', 17),
(18, 2398.00, 'Completed', 18),
(19, 2799.00, 'Completed', 19),
(20, 1196.00, 'Pending', 20),
(21, 3499.00, 'Completed', 21),
(22, 2998.00, 'Completed', 22),
(23, 3299.00, 'Failed', 23),
(24, 1798.00, 'Completed', 24),
(25, 1799.00, 'Refunded', 25),
(26, 1197.00, 'Completed', 26),
(27, 1998.00, 'Pending', 27),
(28, 6499.00, 'Completed', 28),
(29, 1245.00, 'Completed', 29),
(30, 998.00, 'Pending', 30);

SELECT * FROM payments;

SELECT 'Customers' AS Table_Name,
       COUNT(*) AS Total_Records
FROM Customers

UNION ALL

SELECT Cust_id, COUNT(*) AS Duplicate_Count
FROM Customers
GROUP BY Cust_id
HAVING COUNT(*) > 1;


-- average price of all products
SELECT
    ROUND(AVG(Price), 2) AS Average_Product_Price
FROM Products;

-- products which are priced above 5000
SELECT
    Product_id,
    Product_name,
    Category,
    Price
FROM Products
WHERE Price > 5000
ORDER BY Price DESC;


-- How many customers are registered in each city
SELECT
    City,
    COUNT(Cust_id) AS Total_Customers
FROM Customers
GROUP BY City
ORDER BY Total_Customers DESC;

-- What are all the orders with Delivered status
SELECT
    Order_id,
    Order_date,
    Status,
    Cust_id
FROM Orders
WHERE Status = 'Delivered'
ORDER BY Order_date DESC;

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'Order_Items', COUNT(*)
FROM Order_Items

UNION ALL

SELECT 'Payments', COUNT(*)
FROM Payments;

-- Correct total quantity sold
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM Order_Items;

DESC Customers;
DESC Products;
DESC Orders;
DESC Order_Items;
DESC Payments;






