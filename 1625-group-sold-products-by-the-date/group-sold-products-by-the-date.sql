/* Write your T-SQL query statement below */
with cte as (select sell_date,product,count(distinct product) as num_sold from activities 
group by sell_date,product)
select sell_date,count(num_sold) as num_sold,string_agg(product,',') within group (order by product asc) as products from cte
group by sell_date

 