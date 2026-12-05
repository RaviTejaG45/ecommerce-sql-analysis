select * from orders 
select * from products
select * from order_items
select * from returns
select * from customers
select * from marketing_campaigns
select * from shipments

-- Q1: Calculate total revenue from delivered orders

select count(*) as delivered_orders , round(sum(final_amount),2) as total_revenue from orders where order_status = 'Delivered' 

-- Q2: Analyse monthly revenue trends

select date_trunc('month', order_date) as sales_month,count(*) as monthly_orders , sum(final_amount) as monthly_revenue from orders  WHERE order_status = 'Delivered' group by date_trunc('month', order_date) order by date_trunc('month', order_date)

-- Q3: Identify top-performing Indian states by revenue

select delivery_state , sum(final_amount) as total_revenue , count(*) as total_orders , avg(final_amount) as avg_Revenue from orders where order_status = 'Delivered' group by delivery_state order by sum(final_amount) desc 

-- Q4: Identify top-performing Indian cities by revenue

select delivery_city, sum(final_amount) as total_revenue , count(*) as total_orders , avg(final_amount) from orders where order_status = 'Delivered' group by delivery_city order by sum(final_amount) desc limit 10

-- Q5: Analyse revenue and order distribution by shipping method

select shipping_method, count(*) as total_orders , sum(final_amount) as total_revenue, AVG(final_amount) as average_value from orders where order_status = 'Delivered' group by shipping_method order by sum(final_amount) desc

-- Q6: Analyse revenue and order distribution by marketing channel

select marketing_channel, count(*) as total_orders, sum(final_amount) as total_revenue , avg(final_amount) as avg_amount from orders where order_status = 'Delivered' group by marketing_channel order by sum(final_amount) desc

-- Q7: Identify the best-performing product categories by revenue

select  p.category, sum(o.quantity) as total_quantity, sum(o.item_revenue) as total_revenue, sum(o.profit) as total_profit from order_items o join products p on o.product_id = p.product_id group by p.category order by sum(o.item_revenue) desc

-- Q8: Identify the top 10 best-selling products by units sold

select p.product_id, p.product_name ,p.category, sum(o.quantity) as Units_sold from products p join order_items o on p.product_id = o.product_id group by p.product_id,p.product_name,p.category order by sum(o.quantity) desc limit 10

-- Q9: Identify the top 10 products generating the highest revenue

select p.product_id, p.product_name, p.category, sum(o.quantity), sum(o.item_revenue) from products p join order_items o on p.product_id = o.product_id group by p.product_id,p.product_name,p.category order by sum(o.item_revenue) desc limit 10

-- Q10: Identify the most profitable product categories

select p.category, sum(o.quantity) as quantity_sold, sum(o.profit) as profits, sum(o.item_revenue) as total_revenue from products p join order_items o on p.product_id = o.product_id group by p.category order by profits desc

-- Q11: Identify the brands generating the highest revenue

select p.brand, sum(o.item_revenue) as Brand_revenue ,sum(o.quantity) as quantity_sold from products p join order_items o on p.product_id = o.product_id group by p.brand order by Brand_revenue desc

-- Q12: Identify products with the highest return rates

select 
p.product_name,
p.product_id,
sum(o.quantity) as quantity_sold , 
count(distinct r.return_id) as quantity_returned,
round(COUNT(DISTINCT r.return_id) * 100.0 / nullif(COUNT(DISTINCT o.order_id),0),3) as return_rate_percentage
from products p
join order_items o on p.product_id = o.product_id
left join returns r on p.product_id = r.product_id 
and o.order_id = r.order_id 
group by p.product_name, p.product_id
order by return_rate_percentage desc;

-- Q13: Identify products with low sales but high stock levels

select p.product_name, p.stock_quantity as remaining_quantity , sum(o.item_revenue) as product_revenue, coalesce(sum(o.quantity),0) as units_sold from products p left join order_items o on p.product_id = o.product_id group by p.product_name, p.stock_quantity,p.product_id order by p.stock_quantity desc

-- Q14: Identify customer segments generating the highest revenue

select c.customer_segment, count(o.order_id) as orders_per_segment , sum(o.final_amount) as revenue_per_segment, avg(o.final_amount) as average_ordervalue from customers c join orders o on c.customer_id = o.customer_id where order_status = 'Delivered' group by c.customer_segment order by sum(final_amount) desc

-- Q15: Identify the loyalty tiers contributing the highest revenue

select c.loyalty_tier, count(o.order_id) as orders_in_loyalityTire , sum(o.final_amount) as revenue_per_Tier, avg(o.final_amount) as average_ordervalue from customers c join orders o on c.customer_id = o.customer_id where order_status = 'Delivered' group by c.loyalty_tier order by sum(final_amount) desc

-- Q16: Identify the top 10 customers by total spending

select c.customer_id, sum(o.final_amount) as total_spending, count(o.order_id) as total_orders from customers c join orders o on c.customer_id = o.customer_id where o.order_status = 'Delivered' group by c.customer_id order by sum(o.final_amount) desc limit 10

-- Q17: Analyse customer purchases by age group

select c.age_group, count(o.order_id) as orders_per_AgeGroup, sum(o.final_amount) as total_revenue from customers c join orders o on c.customer_id = o.customer_id where o.order_status = 'Delivered' group by c.age_group order by sum(o.final_amount) desc 

-- Q18: Identify the cities with the highest number of customers

select city, count(distinct customer_id) as customers_In_City from customers group by city order by count(distinct customer_id) desc

-- Q19: Calculate the percentage of customers who are repeat purchasers

WITH customer_orders AS (
    SELECT
        c.customer_id,
        COUNT(o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id
)
SELECT
    COUNT(*) FILTER (WHERE total_orders > 1) AS repeat_customers,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) FILTER (WHERE total_orders > 1) * 100.0
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM customer_orders;

-- Q20: Identify the most valuable customer cities by revenue

select c.city, count(distinct c.customer_id) as customer_in_city , sum(o.final_amount) as revenue_by_city from customers c join orders o on c.customer_id = o.customer_id where o.order_status = 'Delivered' group by c.city order by sum(o.final_amount) desc limit 10

-- Q21: Identify marketing channels generating the highest revenue

select marketing_channel, sum(final_amount) as total_revenue , count(order_id) as orders_by_marketing, avg(final_amount) as average_order_value from orders where order_status = 'Delivered' group by marketing_channel order by sum(final_amount) desc 

-- Q22: Identify marketing campaigns with the highest return on investment (ROI)

select m.campaign_name, SUM(o.final_amount) as campaign_generated_revenue, round((sum(o.final_amount) - m.campaign_cost) * 100.0 / nullif(m.campaign_cost,0),2) as roi_percentage from orders o join marketing_campaigns m on o.campaign_id = m.campaign_id WHERE o.order_status = 'Delivered' group by m.campaign_name,m.campaign_cost order by roi_percentage desc

-- Q23: Identify marketing campaigns generating the highest number of conversions

select m.campaign_name, count(o.order_id) as total_conversions from marketing_campaigns m join orders o on m.campaign_id = o.campaign_id where o.order_status = 'Delivered' group by m.campaign_name order by total_conversions desc limit 10

-- Q24: Identify marketing campaigns with the highest acquisition cost

select m.campaign_name, max(m.campaign_cost) as Total_campaign_cost, count(o.order_id) as total_conversions, round(max(m.campaign_cost) / nullif(count(o.order_id),0),2) as cpa from marketing_campaigns m join orders o on m.campaign_id = o.campaign_id where o.order_status = 'Delivered' group by m.campaign_name order by cpa desc

-- Q25: Analyse how different discount levels affect sales revenue

select discount_percentage, count(order_id) as total_orders, sum(final_amount) as total_revenue , ROUND(AVG(final_amount), 2) AS average_order_value from orders where order_status = 'Delivered' group by discount_percentage order by sum(final_amount) desc

-- Q26: Calculate the overall product return rate

select count(distinct o.order_id) as total_orders ,count(distinct r.order_id) as return_orders ,round(COUNT(DISTINCT r.order_id) * 100.0 / nullif(count(distinct o.order_id),0),2) as return_percentage from orders o left join returns r on r.order_id = o.order_id  

-- Q27: Identify the most common product return reasons

select return_reason, count(order_id) as total_return , round(count(return_id) * 100.0 / sum(count(return_id)) over(),2) as percentage_returns from returns group by return_reason order by count(order_id ) desc

-- Q28: Analyse order fulfilment performance by shipping method

select shipping_method, count(order_id) as total_orders, count(order_id) filter (where order_status = 'Delivered') as Delivered_orders, count(order_id) filter (where order_status = 'Cancelled') as cancelled_orders, ROUND(COUNT(*) FILTER (WHERE order_status = 'Delivered') * 100.0 / NULLIF(COUNT(*), 0), 2) as delivery_success_percentage, round(count(*) filter (where order_status = 'Cancelled') * 100.0 / nullif(count(*),0), 2) AS cancellation_percentage from orders group by shipping_method order by delivery_success_percentage desc 

-- Q29: Analyse order status distribution across shipping methods.

select shipping_method , order_status, count(order_id) as total_orders , round(count(*) * 100.0 / sum(count(*)) over(partition by shipping_method), 2) as status_percentage , dense_rank() over(partition by shipping_method order by count(*) desc) as status_rank from orders group by shipping_method,order_status

-- Q30: Identify peak hours of customer order activity.

select extract(hour from order_time) as orders_time , count(order_id) as orders_palced, sum(final_amount) as total_revenue, avg(final_amount) as average_order_value, dense_rank() over(order by count(order_id) desc) as hour_rank from orders group by orders_time ORDER BY hour_rank

-- Q31: Identify customers who have not placed a delivered order in the last 90 days.

WITH customer_activity AS (
    SELECT
        c.customer_id,
        c.gender,
        MAX(o.order_date) AS last_delivered_order
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
        AND o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.gender
)
SELECT
    customer_id,
    gender,
    last_delivered_order,
    CURRENT_DATE - last_delivered_order::date AS inactive_days
FROM customer_activity
WHERE last_delivered_order IS NULL
   OR last_delivered_order < CURRENT_DATE - INTERVAL '90 days'
ORDER BY inactive_days DESC NULLS LAST;

-- Q32: Identify orders with the largest number of items purchased.

select order_id, sum(quantity) as total_quantity, count(distinct product_id) as total_products_purchased, sum(item_revenue) as order_revenue from order_items group by order_id order by total_quantity desc

-- Q33: Identify which days of the week receive the highest number of orders.

select trim(to_char(order_date, 'Day')) , count(order_id) as total_orders, avg(final_amount) as average_orderValue, dense_rank() over(order by count(order_id) desc) as Days_rank from orders group by to_char(order_date, 'Day')  order by count(order_id) desc

-- Q34: Evaluate order performance based on coupon code usage.

select coupon_code, count(order_id) as Total_orders, sum(final_amount) as total_revenue, round(avg(final_amount),2) as average_order_value, round(avg(discount_percentage),3) as average_discount_per , dense_rank() over(order by sum(final_amount) desc) as Coupon_rank from orders where coupon_code is not null group by coupon_code ORDER BY total_revenue DESC

-- Q35: Identify how many new customers the business acquired each month.

select count(distinct c.customer_id) , 


-- Q35: Analyse monthly customer acquisition trends

WITH first_order AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    DATE_TRUNC('month', f.first_order_date) AS acquisition_month,
    COUNT(f.customer_id) AS new_customers,
    SUM(o.final_amount) AS first_order_revenue
FROM first_order f
JOIN orders o
    ON f.customer_id = o.customer_id
    AND f.first_order_date = o.order_date
    AND o.order_status = 'Delivered'
GROUP BY DATE_TRUNC('month', f.first_order_date)
ORDER BY acquisition_month;

-- Q36: Identify which order value ranges generate the highest profit and profit margin.

with order_profit as (select order_id ,sum(profit) as total_profit from order_items group by order_id),
order_category as (select o.order_id, o.final_amount, p.total_profit , CASE
    WHEN final_amount < 1000 THEN 'Below 1000'
    WHEN final_amount <= 5000 THEN '1000-5000'
    WHEN final_amount <= 10000 THEN '5001-10000'
    ELSE 'Above 10000'
END as order_range
from orders o join order_profit p on o.order_id = p.order_id)
SELECT
    order_range,
    COUNT(order_id) AS total_orders,
    SUM(final_amount) AS total_revenue,
    SUM(total_profit) AS total_profit,
	ROUND(SUM(total_profit) * 100.0 / NULLIF(SUM(final_amount), 0), 2) as profit_margin_percentage,
    dense_rank() over(order by SUM(total_profit) desc) as profit_rank

FROM order_category
GROUP BY order_range
ORDER BY total_profit DESC;

-- Q37: Segment customers based on Recency, Frequency, and Monetary value (RFM).

WITH customer_rfm AS (
    SELECT
        c.customer_id,
        CURRENT_DATE - MAX(o.order_date::date) AS recency,
        COUNT(o.order_id) AS frequency,
        SUM(o.final_amount) AS monetary
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
),

rfm_scores AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM customer_rfm
)

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
            THEN 'Champions'
        WHEN f_score >= 4 AND m_score >= 3
            THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score >= 2
            THEN 'Potential Loyalists'
        WHEN r_score <= 2 AND f_score >= 3
            THEN 'At Risk'
        WHEN r_score = 1 AND f_score <= 2
            THEN 'Lost Customers'
        ELSE 'Regular Customers'
    END AS customer_segment
FROM rfm_scores
ORDER BY r_score DESC, f_score DESC, m_score DESC;

-- Q38: Identify customers with the highest lifetime revenue

select c.customer_id , count(o.order_id) as total_orders, sum(o.final_amount) as total_revenue, round(avg(final_amount),2) as average_order_value, dense_rank() over(order by sum(o.final_amount) desc) as revenue_rank from customers c join orders o on c.customer_id = o.customer_id group by c.customer_id ORDER BY total_revenue DESC

-- Q39: Calculate the repeat purchase rate and identify the percentage of customers who placed more than one order

with custom as (
select customer_id, count(order_id) as total_orders from orders group by customer_id),
repeat_customers as (
select customer_id as customer_Id, count(order_id) as total_orders from orders group by customer_id having count(order_id) > 1 ),
total AS (
    SELECT COUNT(*) AS total_customers FROM custom
),
repeat AS (
    SELECT COUNT(*) AS repeat_customers FROM repeat_customers
)
SELECT
    total_customers,
    repeat_customers,
    ROUND((repeat_customers::numeric / total_customers) * 100, 2) AS repeat_purchase_rate
FROM total
CROSS JOIN repeat;

-- Q40: Analyze monthly sales growth and compare each month's revenue with the previous month using LAG().

with revenue as(select extract('year' from order_date) as sales_year, extract('month' from order_date) as sales_month, sum(final_amount) as monthly_revenue  from orders group by extract('year' from order_date), extract('month' from order_date)),
montly_comparision as (select sales_year, sales_month,monthly_revenue,lag(monthly_revenue) over(order by sales_year,sales_month) as prev_month_revenue from revenue)
select * , monthly_revenue - prev_month_revenue as revenue_diff from montly_comparision order by sales_year,sales_month;

-- Q41: Identify shipment delays and analyze their frequency
 
select shipping_method, count(*) FILTER (WHERE delayed_flag = 1) as delayed_orders , avg(actual_delivery_date - expected_delivery_date) FILTER (WHERE delayed_flag = 1)  as delayed_days , count(*) filter(where delayed_flag = 1) * 100.0 / count(*) as delay_percentage from shipments group by shipping_method

-- Q42: Analyze shipment status distribution across different shipping methods.

select shipping_method, delivery_status ,count(order_id) as total_orders, count(order_id) * 100.0 / sum(count(order_id)) over(partition by shipping_method) as status_percentage , dense_rank() over(partition by shipping_method order by count(order_id) desc) as status_rank from shipments group by shipping_method,delivery_status 

-- Q43: Compare average shipping costs across shipping methods and destinations.

select s.shipping_method, s.delivery_city, sum(o.shipping_fee), round(avg(o.shipping_fee),2), dense_rank() over(PARTITION BY s.shipping_method order by avg(o.shipping_fee) desc) from shipments s join orders o on o.order_id = s.order_id group by s.shipping_method, s.delivery_city

-- Q44: Identify the most frequently used payment methods and their transaction amounts.

select payment_method,count(order_id) as total_orders, sum(amount_paid) as total_amount, avg(amount_paid) as average_amount, dense_rank() over(order by sum(amount_paid) desc),COUNT(order_id) * 100.0 / SUM(COUNT(order_id)) OVER () as transaction_percentage from payments group by payment_method

-- Q45: Analyze successful, failed, and pending payments across payment methods.

select payment_method, count(order_id) filter (where payment_status = 'Failed') as failed_orders, COUNT(order_id) FILTER (WHERE payment_status = 'Failed') * 100.0
/ COUNT(order_id) as failed_percentage, count(order_id) filter (where payment_status = 'Success') as sucess_orders, COUNT(order_id) FILTER (WHERE payment_status = 'Success') * 100.0
/ COUNT(order_id) as success_percentage, count(order_id) filter (where payment_status = 'Not Charged') as Notcharged_orders, COUNT(order_id) FILTER (WHERE payment_status = 'Not Charged') * 100.0
/ COUNT(order_id) as Not_charged_per, count(order_id) filter (where payment_status = 'Refunded') as Refunded_orders , COUNT(order_id) FILTER (WHERE payment_status = 'Refunded') * 100.0
/ COUNT(order_id) as Refunded_percentage from payments group by payment_method

-- Q46: Identify payment methods with the highest successfully collected revenue

select payment_method, sum(amount_paid) filter (where payment_status = 'Success') as total_sucessful_amount, round(avg(amount_paid) filter (where payment_status = 'Success'),2), round(SUM(amount_paid) FILTER (WHERE payment_status = 'Success') * 100.0
/
SUM(SUM(amount_paid) FILTER (WHERE payment_status = 'Success')) OVER (),2) as revenue_percentage, dense_rank() over(order by sum(amount_paid) filter (where payment_status = 'Success') desc) from payments group by payment_method

-- Q47: Analyze customer ratings and identify the best- and worst-rated products.

select p.product_name ,  count(c.review_id) as total_ratings_given, round(avg(c.rating),2) as average_rating, round(COUNT(*) FILTER (WHERE c.rating >= 4) * 100.0
/ COUNT(*),2) as positive_rating_percentag , dense_rank() over(order by avg(c.rating) desc) as rating_rank from products p join customer_reviews c on p.product_id = c.product_id group by p.product_name HAVING COUNT(c.review_id) >= 10

-- Q48: Categorize products based on customer review ratings.

select 
p.product_name,
CASE
    WHEN rating >= 4 THEN 'Positive'
    WHEN rating = 3 THEN 'Neutral'
    WHEN rating <= 2 THEN 'Negative'
END as sentiments,
count(c.review_id) as total_reviews,
ROUND(
    COUNT(c.review_id) * 100.0 /
    SUM(COUNT(c.review_id)) OVER (PARTITION BY p.product_name),
    2
) AS sentiment_percentage
from customer_reviews c
join products p 
on p.product_id = c.product_id
group by  p.product_name, sentiments

-- Q49: Analyze how customer ratings are distributed across products and identify products with the most low ratings.

SELECT
    p.product_name,
    COUNT(c.review_id) FILTER (WHERE c.rating <= 2) AS low_rating_count,
    ROUND(
        COUNT(c.review_id) FILTER (WHERE c.rating <= 2) * 100.0
        / COUNT(c.review_id),
        2
    ) AS low_rating_percentage,
    DENSE_RANK() OVER (
        ORDER BY COUNT(c.review_id) FILTER (WHERE c.rating <= 2) DESC
    ) AS low_rating_rank
FROM customer_reviews c
JOIN products p
    ON p.product_id = c.product_id
GROUP BY p.product_name
ORDER BY low_rating_rank;

-- 50: Identify the relationship between customer satisfaction and product returns.

WITH review_analysis AS (
    SELECT
        product_id,
        ROUND(AVG(rating), 2) AS average_rating,
        COUNT(review_id) AS total_reviews
    FROM customer_reviews
    GROUP BY product_id
),

return_analysis AS (
    SELECT
        product_id,
        COUNT(DISTINCT return_id) AS total_returns
    FROM returns
    GROUP BY product_id
),

sales_analysis AS (
    SELECT
        product_id,
        SUM(quantity) AS units_sold
    FROM order_items
    GROUP BY product_id
)

SELECT
    p.product_id,
    p.product_name,
    COALESCE(rv.average_rating, 0) AS average_rating,
    COALESCE(rv.total_reviews, 0) AS total_reviews,
    COALESCE(rt.total_returns, 0) AS total_returns,
    COALESCE(sa.units_sold, 0) AS units_sold,

    ROUND(
        COALESCE(rt.total_returns, 0) * 100.0
        / NULLIF(sa.units_sold, 0),
        2
    ) AS return_rate_percentage,

    CASE
        WHEN rv.average_rating < 3
             AND COALESCE(rt.total_returns, 0) > 0
            THEN 'Low Rating - Returns Observed'
        WHEN rv.average_rating >= 4
             AND COALESCE(rt.total_returns, 0) > 0
            THEN 'High Rating - Returns Observed'
        WHEN rv.average_rating < 3
            THEN 'Low Rating'
        ELSE 'Other Products'
    END AS product_category

FROM products p

LEFT JOIN review_analysis rv
    ON p.product_id = rv.product_id

LEFT JOIN return_analysis rt
    ON p.product_id = rt.product_id

LEFT JOIN sales_analysis sa
    ON p.product_id = sa.product_id

ORDER BY return_rate_percentage DESC NULLS LAST;
