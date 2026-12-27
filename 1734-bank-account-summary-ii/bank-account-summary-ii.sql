/* Write your T-SQL query statement below */
select us.name,sum(amount) as Balance from users us 
left join transactions ts on us.account = ts.account 
group by us.name
having sum(amount)>10000