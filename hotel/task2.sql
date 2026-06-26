WITH booking_enriched AS (
    SELECT
        c.ID_customer,
        c.name,
        h.ID_hotel,
        h.name AS hotel_name,
        r.price,
        b.ID_booking
    FROM Customer c
    JOIN Booking b ON b.ID_customer = c.ID_customer
    JOIN Room r ON r.ID_room = b.ID_room
    JOIN Hotel h ON h.ID_hotel = r.ID_hotel
),
customer_stats AS (
    SELECT
        ID_customer,
        name,
        COUNT(*) AS total_bookings,
        SUM(price) AS total_spent,
        COUNT(DISTINCT ID_hotel) AS unique_hotels
    FROM booking_enriched
    GROUP BY ID_customer, name
),
condition1 AS (
    SELECT *
    FROM customer_stats
    WHERE total_bookings > 2
      AND unique_hotels > 1
),
condition2 AS (
    SELECT *
    FROM customer_stats
    WHERE total_spent > 500
)
SELECT
    c1.ID_customer,
    c1.name,
    c1.total_bookings,
    c1.total_spent,
    c1.unique_hotels
FROM condition1 c1
JOIN condition2 c2
    ON c1.ID_customer = c2.ID_customer
ORDER BY total_spent ASC;