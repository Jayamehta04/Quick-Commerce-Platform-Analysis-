CREATE DATABASE quick_commerce_analysis;
USE quick_commerce_analysis;

SELECT COUNT(*) AS total_orders
FROM quick_commerce_orders;

SELECT * FROM quick_commerce_orders LIMIT 20;

 -- Q1. Which platform generates the highest total revenue and receives the most orders?

       SELECT platform,
       COUNT(order_value_inr)as total_orders,
       SUM(order_value_inr)as total_revenue
       FROM quick_commerce_orders
       GROUP BY platform 
       ORDER BY total_orders DESC;
       

-- Q2. Which platform has the highest average order value?

       SELECT platform,
       AVG(order_value_inr)as average_order_value
       FROM quick_commerce_orders
       GROUP BY platform 
       ORDER BY average_order_value DESC;
       

-- Q3. Which product categories generate the highest total revenue?

       SELECT product_category,
       SUM(order_value_inr)as total_revenue
       FROM quick_commerce_orders
       GROUP BY product_category
       ORDER BY total_revenue DESC;
       

-- Q4. Which platform and product category combination generates the highest revenue?

       SELECT platform,product_category,
       SUM(order_value_inr)as total_revenue
       FROM quick_commerce_orders
       GROUP BY platform,product_category
       ORDER BY total_revenue DESC;
       
       
-- Q5. Which platform has the fastest average delivery time?

       SELECT platform,
       AVG(delivery_time_minutes)as average_delivery_time
       FROM quick_commerce_orders
       GROUP BY platform
       ORDER BY average_delivery_time ASC;
      

-- Q6. Which platform has the highest delivery delay rate?
 
       SELECT platform,
      ROUND(AVG(delay_flag)*100,2) as delivery_delay_rate
       FROM quick_commerce_orders
       GROUP BY platform
       ORDER BY delivery_delay_rate DESC;


-- Q7. Which platform has the highest average customer service rating?

       SELECT platform,
       ROUND(AVG(service_rating),2)as average_service_rating
       FROM quick_commerce_orders
       GROUP BY platform
       ORDER BY average_service_rating DESC;
      

-- Q8. Which platform has the highest refund request rate?

       SELECT platform,
       ROUND(AVG(refund_flag)*100,2)as refund_request_rate
       FROM quick_commerce_orders
       GROUP BY platform
       ORDER BY refund_request_rate DESC;


-- Q9. Are delayed orders more likely to result in refund requests?

	SELECT
    CASE
        WHEN delay_flag = 1 THEN 'Delayed'
        ELSE 'Not Delayed'
    END AS delivery_status,
    ROUND(AVG(refund_flag) * 100, 2) AS refund_request_rate
FROM quick_commerce_orders
GROUP BY delay_flag
ORDER BY refund_request_rate DESC;


-- Q10. Which platforms have the highest proportion of repeat customers?

    SELECT platform,
    COUNT(DISTINCT customer_id) AS unique_customers
	FROM quick_commerce_orders
    GROUP BY platform
    ORDER BY unique_customers DESC;