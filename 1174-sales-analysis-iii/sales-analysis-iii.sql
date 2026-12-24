/* Write your T-SQL query statement below */
--select pr.product_name,sl.* from product pr 
--left join sales sl on pr.product_id = sl.product_id


with cte as (select product_id,max(sale_date) as maxdt,min(sale_date) as mindt from sales
group by product_id
having min(sale_date) >='2019-01-01'and max(sale_date) <='2019-03-31')
select pr.product_id,pr.product_name from product pr 
inner join cte ct on pr.product_id = ct.product_id