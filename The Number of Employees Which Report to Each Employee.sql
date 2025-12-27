select b.employee_id ,b.name ,a.reports_count,a.average_age
from (select reports_to,count(*)as reports_count,round(avg(age)) as average_age from Employees group by reports_to) a
inner join Employees b
on a.reports_to=b.employee_id
order by b.employee_id