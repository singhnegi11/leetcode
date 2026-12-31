/* Write your T-SQL query statement below */
select name,isnull(sum(rest),0) as rest,
isnull(sum(paid),0) as paid,
isnull(sum(canceled),0) as canceled,
isnull(sum(refunded),0) as refunded from product pt 
left join invoice ie on pt.product_id=ie.product_id
group by name 
order by name