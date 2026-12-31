/* Write your T-SQL query statement below */
with cte as (select 
    case when sa.student_id <> sb.student_id and sa.student_id <> sc.student_id 
    and sa.student_name <> sb.student_name and sa.student_name <> sc.student_name then sa.student_name end as member_a,
    case when sb.student_id <> sa.student_id and sb.student_id <> sc.student_id 
    and sb.student_name <> sa.student_name and sb.student_name <> sc.student_name then sb.student_name end as member_b,
    case when sb.student_id <> sa.student_id and sb.student_id <> sc.student_id 
    and sb.student_name <> sa.student_name and sb.student_name <> sc.student_name then sc.student_name end as member_c
from schoola as sa,schoolb as sb,schoolc as sc )
select member_a,member_b,member_c from cte 
where member_a is not null and member_b is not null and member_c is not null
 
