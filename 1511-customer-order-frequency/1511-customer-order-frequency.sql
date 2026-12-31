/* Write your T-SQL query statement below */
with cte as (select ct.customer_id,ct.name,month(os.order_date) as mnt,sum(os.quantity*pt.price) as tot  from customers ct
left join orders os on ct.customer_id = os.customer_id
left join product pt on os.product_id=pt.product_id
where month(order_date) in ('6','7') and year(order_date) = '2020'
group by ct.customer_id,ct.name,month(os.order_date))

select customer_id,name from cte 
where tot>=100
group by customer_id,name
having count(distinct mnt) =2

