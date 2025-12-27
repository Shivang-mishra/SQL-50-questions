select s.user_id,ifnull(round(sum(case when c.action='confirmed' then 1 else 0 end)*1.0/count(c.user_id),2),0) as confirmation_rate
from Confirmations c
right join Signups s
on c.user_id=s.user_id
group by s.user_id