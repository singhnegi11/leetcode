/* Write your T-SQL query statement below */
with cte as (select user_id, count(distinct session_id) as cnt from activity
where activity_date <= '2019-07-27' and activity_date > dateadd(day,-30,'2019-07-27')
group by user_id)

select isnull(round(avg(cnt*1.0),2),0) as average_sessions_per_user from cte 


