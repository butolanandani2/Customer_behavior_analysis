create database customer_behaviour;
use customer_behaviour;
select * from customer limit 20;

select * from customer;

# what is a total revenue generate by male vs female? 

select gender, sum(purchase_amount) as revenue from customer
group by gender;

# which customers used a discount but still spent more than the average purchase amount??

select customer_id, purchase_Amount from customer
where discount_applied = "yes" and purchase_amount >= (select avg(purchase_amount) from customer);


# which are the top 5 products with the highest average review rating?

select item_purchased , round(avg(review_rating),2) as avg_review_rating from customer
group by item_purchased
order by avg_review_rating desc
limit 5;

# compare the average purchase amounts between standard and express shipping?

select shipping_type,
round(avg(purchase_amount),2) as avg_purchase_amount
from customer
where shipping_type in ("standard", "express")
group by shipping_type;

# Do subscribed customers spend more? compare average spend and total revenue between subscribers?
 select subscription_status,
 count(customer_id) as total_customers,
 round(avg(purchase_amount),2) as avg_spend,
 round(sum(purchase_Amount),2) as total_revenue
 from customer
 group by subscription_status 
 order by total_revenue, avg_spend desc; 
 

# which 5 products have the highest percentage of purchases with discounts applied?
 select item_purchased,
 round(sum(case when discount_applied = "yes" then 1 else 0 end)/ count(*)*100,2) as discount_rate
from customer
group by item_purchased
order by discount_rate desc
limit 5;

select * from customer;
 
# segment customers into new, returning,and loyal based on their total number of previous purchases, and show the count of each segment?
with customer_type as(
select customer_id, previous_purchases,
case
    when previous_purchases = 1 then "new"
    when previous_purchases between 2 and 10 then "returning"
    else "loyal"
    end as customer_segment
from customer
)
select customer_segment ,count(*) as "Number of customers"
from customer_type
group by customer_segment;

# what are the top 3 most purchased products within each category?
with item_counts as(
select category,item_purchased,
count(customer_id) as total_orders,
Row_Number()over(partition by category order by count(customer_id) desc) as item_rank
from customer
group by category,item_Purchased
)
select item_rank ,category ,item_purchased ,total_orders
 from item_counts
 where item_rank <=3;

# Are customers who are repeat buyers(more than 5 previous purchases) also likely to subscribe?
select subscription_status,
count(customer_id) as repeat_buyers
 from customer
where previous_purchases >5
group by subscription_status
order by repeat_buyers desc;

# what is the revenue contribution of each age group?
select age_group,
sum(purchase_amount) as total_revenue
from customer
group by age_group
order by total_revenue desc;