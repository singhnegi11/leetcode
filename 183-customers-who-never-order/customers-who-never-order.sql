/* Write your T-SQL query statement below */
select cs.name as customers from customers cs
left join orders os on cs.id = os.customerid
where os.customerid is  null