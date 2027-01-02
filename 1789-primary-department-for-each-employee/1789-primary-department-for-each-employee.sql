/* Write your T-SQL query statement below */
with cte as (select *,count(*) over (partition by employee_id) as cnt  from employee)
select employee_id,department_id from cte 
where cnt = 1 or (cnt<>1 and primary_flag ='Y')


