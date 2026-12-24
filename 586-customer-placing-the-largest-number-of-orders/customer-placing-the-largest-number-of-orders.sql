/* Write your T-SQL query statement below */
with ordernum as (select customer_number, count(*) as cn  from orders
group by customer_number)
select customer_number from ordernum
where cn = (select max(cn) from ordernum)
