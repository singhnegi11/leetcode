/* Write your T-SQL query statement below */
with cte as (select seller_id, sum(price) as tot_price from sales
group by seller_id)
select seller_id from cte 
where tot_price = (select max(tot_price) from cte)