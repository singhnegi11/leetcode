/* Write your T-SQL query statement below */
with cte as (select *,(rating*1.0/position) as tot_qua from queries)
select query_name,round(avg(tot_qua),2) as quality,round(((sum(case when rating<3 then 1 else 0 end))*100.0/count(*)),2)as poor_query_percentage from cte 
group by query_name
