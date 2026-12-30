/* Write your T-SQL query statement below */

with cte as (select delivery_id,case when order_date = customer_pref_delivery_date then 1 else 0 end as action from delivery)
select round(((sum(action)*100.0)/count(delivery_id)),2) as immediate_percentage from cte