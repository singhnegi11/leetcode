/* Write your T-SQL query statement below */
with cte as (select sl.buyer_id,
case when pt.product_name = 's8' then 1 else 0 end as s8_flag,
case when pt.product_name = 'iphone' then 1 else 0 end as iphone_flag from product pt
left join sales sl on pt.product_id=sl.product_id)
select buyer_id from cte 
group by buyer_id
having sum(s8_flag)>0 and sum(iphone_flag) = 0
