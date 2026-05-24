/* Write your T-SQL query statement below */
select pr.product_name,sum(os.unit) as unit from orders os
left join products pr on os.product_id = pr.product_id
where month(os.order_date) =02 and year(os.order_date) = 2020
group by pr.product_name
having sum(os.unit)>=100
