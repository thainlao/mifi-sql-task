WITH booking_data AS (
    SELECT
        c.ID_customer,
        c.name,
        c.email,
        c.phone,
        h.name AS hotel_name,
        b.ID_booking,
        (b.check_out_date - b.check_in_date) AS stay_days
    FROM Customer c
    JOIN Booking b ON b.ID_customer = c.ID_customer
    JOIN Room r ON r.ID_room = b.ID_room
    JOIN Hotel h ON h.ID_hotel = r.ID_hotel
),
agg AS (
    SELECT
        ID_customer,
        name,
        email,
        phone,
        COUNT(*) AS total_bookings,
        COUNT(DISTINCT hotel_name) AS unique_hotels,
        STRING_AGG(DISTINCT hotel_name, ',') AS hotels_list,
        AVG(stay_days) AS avg_stay
    FROM booking_data
    GROUP BY ID_customer, name, email, phone
)
SELECT
    name,
    email,
    phone,
    total_bookings,
    hotels_list,
    ROUND(avg_stay, 4) AS avg_stay
FROM agg
WHERE total_bookings > 2
  AND unique_hotels > 1
ORDER BY total_bookings DESC;