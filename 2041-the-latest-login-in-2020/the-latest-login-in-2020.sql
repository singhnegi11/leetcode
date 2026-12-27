/* Write your T-SQL query statement below */
with cte as(select user_id,time_stamp, row_number() over(partition by user_id order by time_stamp desc) as rn from logins
where year(time_stamp)= '2020')
select user_id, time_stamp as last_stamp from cte 
where rn =1