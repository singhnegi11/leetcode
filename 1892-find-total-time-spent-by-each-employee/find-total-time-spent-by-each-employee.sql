/* Write your T-SQL query statement below */
with cte as (select *, (out_time-in_time) as net_time from employees)
select event_day as day,emp_id,sum(net_time) as total_time from cte 
group by event_day,emp_id