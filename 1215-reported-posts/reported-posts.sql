/* Write your T-SQL query statement below */
select extra as report_reason,count(distinct post_id) as report_count  from actions
where action_date = '2019-07-04' and action = 'report'
group by extra
order by report_count