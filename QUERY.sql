--Query 1


select m.match_id, m.fixture, m.base_ticket_price

from Matches m
join Match_Statuses ms on m.match_status_id = ms.status_id
where m.tournament_category = 'Champions League'

  and ms.status_name = 'Available';





-- Query 2


select user_id, full_name, email
from Users
where LOWER(full_name) like 'tanvir%' 

   or LOWER(full_name) like '%haque%';


-- Query 3


select b.booking_id, b.user_id, b.match_id, 
       COALESCE(bps.status_name, 'Action Required') as systematic_status

from Bookings b

left join Booking_Payment_Statuses bps on b.payment_status_id = bps.status_id
where b.payment_status_id is NULL;


-- Query 4


select 
    b.booking_id,
    u.full_name,
    m.fixture,
    b.total_cost

from bookings b

inner join users u

on b.user_id = u.user_id

inner join matches m
on b.match_id = m.match_id;

-- Query 5


select 
    u.user_id,
    u.full_name,
    b.booking_id

from users u

left join bookings b

on u.user_id = b.user_id

order by u.user_id, b.booking_id;




-- Query 6


select 
    booking_id,
    match_id,
    total_cost

from bookings

where total_cost > (
    select AVG(total_cost)
    from bookings
);


-- Query 7


select 
    match_id,
    fixture,
    base_ticket_price

from matches

order by base_ticket_price desc

limit 2 offset 1;