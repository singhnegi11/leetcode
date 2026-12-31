/* Write your T-SQL query statement below */
select trim(lower(product_name)) as product_name,format(sale_date,'yyyy-MM') as sale_date ,count(*)  as total from sales 
group by trim(lower(product_name)),format(sale_date,'yyyy-MM')
order by product_name,sale_date
