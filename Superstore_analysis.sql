SELECT * FROM superstore.orders;

select region,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY region
ORDER BY total_profit DESC;


select sub_category,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit
from orders
Group by sub_category
Order by total_profit;

select sub_category,
ROUND(AVG(discount) * 100, 1) AS avg_discount,
ROUND(SUM(profit), 2) AS total_profit
from orders
group by sub_category
order by avg_discount DESC;


select segment,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit,
COUNT(*) AS total_orders
From orders
Group by segment
Order by total_profit DESC;

Select city, state, 
Round(sum(profit), 2) as Total_profit,
Count(*) as total_orders
from orders
group by city, state
order by total_profit desc;


Select category, sub_category,
Round(sales, 2) as sales,
Round(discount * 100, 1) as discount_ph,
Round(profit, 2) as profit
from orders
where profit < 0
order by profit asc
Limit 15;

Select category, 
Round(AVG(sales), 2) as avg_sales,
Round(AVG(profit), 2) as avg_profit
from orders
group by category
order by avg_profit desc;

Select region, sub_category,
Round(SUM(profit), 2) as total_profit
from orders 
where sub_category IN( select sub_category
from orders
group by sub_category
Having SUM(profit) < 0)
Group by region, sub_category
order by region, total_profit asc;