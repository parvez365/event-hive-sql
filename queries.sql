-- Query 01 start here ...................!

SELECT b.id AS booking_id,
       u.name AS attendee_name,
       e.id AS event_id,
       e.title AS event_title,
       b.tickets_booked, b.total_price, b.status
FROM bookings b
INNER JOIN users  u ON u.id = b.attendee_id
INNER JOIN events e ON e.id = b.event_id
ORDER BY b.id ASC
LIMIT 15 OFFSET 0;


-- Query 02 start here ...................!

SELECT e.id AS event_id, e.title, e.category FROM events e
WHERE NOT EXISTS (
    SELECT 1 FROM bookings b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;

-- Query 03 start here ...................!

SELECT e.id AS event_id, e.title, e.available_seats, e.price FROM events e
WHERE (e.category = 'tech')
  AND (e.available_seats >= 1)
  AND (e.date >= '2027-02-01 09:00:00')
ORDER BY e.date ASC, e.id ASC;

-- Query 04 start here ...................!

SELECT e.id AS event_id, e.title,
    COUNT(b.id) FILTER (WHERE b.status = 'confirmed') AS confirmed_bookings,
    e.total_seats - e.available_seats AS tickets_sold,
    COALESCE(SUM(b.total_price) FILTER (WHERE b.status = 'confirmed'), 0) AS revenue
FROM events e
JOIN bookings b ON b.event_id = e.id
GROUP BY e.id, e.title, e.total_seats, e.available_seats
HAVING COUNT(b.id) FILTER (WHERE b.status = 'confirmed') > 2
ORDER BY revenue DESC, e.id ASC;