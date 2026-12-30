/* Write your T-SQL query statement below */
select qr.id,qr.year,isnull(np.npv,0) as npv from queries qr
left join  npv np on np.id=qr.id and np.year =qr.year
order by qr.id,qr.year