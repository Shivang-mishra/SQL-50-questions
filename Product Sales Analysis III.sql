select a.product_id,a.first_year,b.quantity,b.price from(select product_id, min(year) as first_year
from Sales
group by product_id) as a
inner join Sales b
on a.product_id =b.product_id and a.first_year=b.year