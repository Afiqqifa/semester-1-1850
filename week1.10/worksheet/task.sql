-- W1
select m.membership, count(t.trip_id), round(sum(t.cost),2) from members m join trips t on t.member_id=m.member_id group by m.membership order by count(t.trip_id) desc;
-- W2
select m.first_name, m.last_name, count(t.trip_id) from trips t join members m ON m.member_id=t.member_id group by m.last_name order by count(t.trip_id) desc, m.last_nam
e asc;
-- W3
select t.trip_id, m.last_name, t.start_station, t.duration_mins from trips t join members m on t.member_id=m.member_id where t.duration_mins>60 group by t.trip_id order by t.duration_mins desc;
-- W4
select s.name, count(t.trip_id) from trips t join stations s on s.station_id=t.start_station where t.start_time>='2026-11-01' and t.start_time<'2026-12-01' group by s.station_id, s.name having count(t.trip_id)>5 order by count(t.trip_id) desc, s.name asc;
-- W5
select m.last_name, round(sum(t.cost),2) from trips t join members m on m.member_id=t.member_id join bikes b on b.bike_id=t.bike_id where b.bike_type='electric' group by m.last_name having sum(t.cost)>5
0 order by round(sum(t.cost),2) desc;