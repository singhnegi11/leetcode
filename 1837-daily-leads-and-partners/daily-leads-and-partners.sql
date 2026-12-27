/* Write your T-SQL query statement below */
with cte as (select date_id,make_name,
dense_rank() over (partition by date_id,make_name order by lead_id)as cnt_leads,
dense_rank() over (partition by date_id,make_name order by partner_id)as cnt_partners
from dailysales)
select date_id,make_name,count(distinct(cnt_leads)) as unique_leads,count(distinct(cnt_partners)) as unique_partners from cte
group by date_id,make_name
