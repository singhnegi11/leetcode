/* Write your T-SQL query statement below */
select min(abs(pt1.x-pt2.x)) as shortest from point pt1
cross join point pt2 
where pt1.x != pt2.x