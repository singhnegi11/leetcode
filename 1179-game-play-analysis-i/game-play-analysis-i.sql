/* Write your T-SQL query statement below */
with rankactivity as (select *, rank() over(partition by player_id order by event_date) as rn from activity)
select player_id,event_date as first_login from rankactivity
where rn = 1