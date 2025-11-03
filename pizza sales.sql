# What days and times do we tend to be busiest?
SELECT 
    DAYNAME(date) AS day_of_week,
    HOUR(time) AS hour_of_day,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYNAME(date), HOUR(time)
ORDER BY total_orders DESC;

#How many pizzas are we making during peak periods?
SELECT 
    DAYNAME(o.date) AS day_of_week,
    HOUR(o.time) AS hour_of_day,
    SUM(od.quantity) AS total_pizzas
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY DAYNAME(o.date), HOUR(o.time)
ORDER BY total_pizzas DESC;

# What are our best and worst-selling pizzas?
SELECT 
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_sold DESC;

# What’s our average order value?

SELECT 
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM (
    SELECT 
        od.order_id,
        SUM(od.quantity * p.price) AS order_total
    FROM order_details od
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY od.order_id
) AS order_totals;

# How well are we utilizing our seating capacity?

SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(COUNT(DISTINCT order_id) / 60 * 100, 2) AS seat_utilization_percent,
    ROUND(COUNT(DISTINCT order_id) / 15, 2) AS avg_orders_per_table
FROM orders;


