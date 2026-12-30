/* Write your T-SQL query statement below */
with cte as (select ad_id,sum(case when action = 'Clicked' then 1 else 0 end) as ads_total_clicks,
sum(case when action = 'Viewed' then 1 else 0 end) as ad_total_views from ads
group by ad_id )
select ad_id,isnull(round((ads_total_clicks*100.0)/nullif((ads_total_clicks+ad_total_views),0),2),0) as ctr from cte
order by ctr desc,ad_id