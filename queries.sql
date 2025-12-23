-- Query-1
SELECT
    b.booking_id,
    u.name AS customer_name,
    v.name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.status
FROM bookings b
JOIN users u
    ON b.user_id = u.user_id
JOIN vehicles v
    ON b.vehicle_id = v.vehicle_id
WHERE u.role = 'customer';

-- Query-2
SELECT
    v.vehicle_id,
    v.name,
    v.type,
    v.model,
    v.registration_number,
    v.rental_price,
    v.status
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.vehicle_id = v.vehicle_id
)
ORDER BY v.vehicle_id;

-- Query-3
SELECT
    vehicle_id,
    name,
    type,
    model,
    registration_number,
    rental_price,
    status
FROM vehicles 
WHERE type = 'car' and status = 'available';

-- Query-4
SELECT
    v.name as vehicle_name,
    count (b.booking_id) as total_bookings
FROM vehicles v
JOIN bookings b
    on v.vehicle_id = b.vehicle_id
GROUP BY v.vehicle_id, v.name
HAVING COUNT(b.booking_id) > 2  
ORDER BY v.vehicle_id;