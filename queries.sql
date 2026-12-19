
-- Query 1:

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings AS b
INNER JOIN users AS u
    ON b.attendee_id = u.id
INNER JOIN events AS e
    ON b.event_id = e.id
ORDER BY b.id ASC;


-- Query 2:
SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;



-- Query 3: Available Tech Events

SELECT
    id AS event_id,
    title,
    available_seats,
    price
FROM events
WHERE category = 'tech'
    AND available_seats >= 1
    AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC;
