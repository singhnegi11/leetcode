/* Write your T-SQL query statement below */
select ct.title from tvprogram tp
left join content ct on tp.content_id = ct.content_id
where month(tp.program_date) = '6' and year(tp.program_date) = '2020' and ct.kids_content = 'Y' AND ct.content_type = 'Movies'
group by ct.title
