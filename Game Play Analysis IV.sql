select round(count(distinct b.player_id)/count(distinct a.player_id),2) fraction
from (select player_id,min(event_date) as first_date from Activity group by player_id) as a
left join Activity b
on a.player_id=b.player_id and b.event_date=a.first_date+INTERVAL 