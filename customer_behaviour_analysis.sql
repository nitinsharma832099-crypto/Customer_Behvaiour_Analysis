USE customer_behaviour;
SELECT * FROM mytable;
select gender,sum(purchase_amount) as revenue from mytable group by gender;
select customer_id,purchase_amount from mytable where discount_applied ='yes' and purchase_amount >=(select avg(purchase_amount) from mytable) ;
select review_rating from mytable where review_rating >= (select avg(review_rating)) limit 5;
select shipping_type ,round(avg(purchase_amount),2) from mytable where shipping_type in('Standard','Express') group by shipping_type;
-- compare average spend between sub and non-sub customers
select subscription_status ,count(customer_id),round(avg(purchase_amount),2) as avg_spend ,round(sum(purchase_amount),2) as total_revenue from mytable group by subscription_status;
select item_purchased from mytable where avg(purchase_amount) = discount_applied group by item_purchased ;
-- are customers who are repetaed buyers(more than 5 previous purchase  also likely to subscribe
select subscription_status ,count(customer_id) as repetaed_buyer from mytable where previous_purchases>5 group by subscription_status;
-- what is revenue contribution of each  age group
select age_group ,sum(purchase_amount) as total_revenue from mytable group by age_group order by total_revenue desc;
