show databases;
use customer_behavior;
#1.How many customers present in the database ?
SELECT COUNT(*) AS total_customers
FROM customer_behavior_data;

#2.What is the gender distribution of customers?
SELECT gender, COUNT(*) AS customers
FROM customer_behavior_data
GROUP BY gender;

#3.What is the average age of customers?
SELECT ROUND(AVG(age),2) AS avg_age
FROM customer_behavior_data;

#4.how are customers distributed across different age groups ?
SELECT age_group, count(*) as customers
FROM customer_behavior_data
group by age_group;

#5.what is the total revenue generated?
select sum(purchase_amount) as total_revenue
from customer_behavior_data;

#6.which product category generates the highest revenue?
select category, sum(purchase_amount) revenue
from customer_behavior_data
group by category
order by revenue desc;

#7.what is the revenue contribution by gender?
select gender, sum(purchase_amount) revenue
from customer_behavior_data
group by gender;

#8.which age group contribute the most revenue?
select age_group, sum(purchase_amount) revenue
from customer_behavior_data
group by age_group
order by revenue desc;

#9.what is the avg purchase amount per transaction?
select round(avg(purchase_amount),2) avg_purchase
from customer_behavior_data;

#10.which catogery are purchased most frequently?
select category, count(*) purchase
from customer_behavior_data
group by category
order by purchase desc;

#11. which category has the highest avg order value?
select category, avg(purchase_amount) avg_order_value
from customer_behavior_data
group by category
order by avg_order_value desc;

#12.which category receive the highest customer rating?
select category, avg(review_rating) avg_rating
from customer_behavior_data
group by category
order by avg_rating desc;

#13.which customers have made the highest umber of previous purchases?
select customer_id, previous_purchases
from customer_behavior_data
order by previous_purchases desc;

#14. who are the top 10 highest spending customers?
select customer_id, sum(purchase_amount) total_spent
from customer_behavior_data
group by customer_id
order by total_spent desc
limit 10;

#15.how many purchases were made using purchases?
select discount_applied, count(*) purchases
from customer_behavior_data
group by discount_applied;

#16.does offereing discount increase revenue?
select discount_applied, sum(purchase_amount) revenue
from customer_behavior_data
group by discount_applied;

#17.During which season is revenue highest?
select season, sum(purchase_amount) revenue
from customer_behavior_data
group by season
order by revenue desc;

#18.which product category performs best in each season?
select season, category, count(*) purchases
from customer_behavior_data
group by season, category;

#19.which payment method is most preferred by customers?
select payment_method, count(*) transactions
from customer_behavior_data
group by payment_method
order by transactions desc;

#20.which shipping option is most frequently selected?
select shipping_type, count(*) order_count
from customer_behavior_data
group by shipping_type;