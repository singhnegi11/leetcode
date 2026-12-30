/* Write your T-SQL query statement below */
select country_name, 
case when avg(weather_state*1.0) <= 15 then 'Cold'
     when  avg(weather_state*1.0) >= 25 then 'Hot'  
     else 'Warm' end as weather_type                   
     from countries cr
left join weather wr on cr.country_id = wr.country_id
where month(day) = '11' and year(day) = '2019'
group by country_name
ORDER BY COUNTRY_NAME