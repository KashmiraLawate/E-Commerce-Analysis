-- calculate total price for each order item

SELECT
    Order_Item_id,
    Quantity,
    Unit_Price,
    Quantity * Unit_Price AS Total_Price
FROM order_items;

-- Total Revenue as per the status of order
select sum(oi.quantity * oi.Unit_Price) as total_revenue
from orders o join order_items oi 
on o. order_id = oi. order_id
where o. status = "Completed";




