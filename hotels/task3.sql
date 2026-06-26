WITH hotel_avg AS (
    SELECT
        h.ID_hotel,
        h.name,
        AVG(r.price) AS avg_price,
        CASE
            WHEN AVG(r.price) < 175 THEN 'Дешевый'
            WHEN AVG(r.price) BETWEEN 175 AND 300 THEN 'Средний'
            ELSE 'Дорогой'
        END AS hotel_type
    FROM Hotel h
    JOIN Room r ON r.ID_hotel = h.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
booking_info AS (
    SELECT
        c.ID_customer,
        c.name AS customer_name,
        h.ID_hotel,
        h.name AS hotel_name,
        ha.hotel_type
    FROM Booking b
    JOIN Customer c ON c.ID_customer = b.ID_customer
    JOIN Room r ON r.ID_room = b.ID_room
    JOIN Hotel h ON h.ID_hotel = r.ID_hotel
    JOIN hotel_avg ha ON ha.ID_hotel = h.ID_hotel
),
customer_hotels AS (
    SELECT
        ID_customer,
        customer_name,
        STRING_AGG(DISTINCT hotel_name, ',') AS visited_hotels,
        MAX(CASE WHEN hotel_type = 'Дорогой' THEN 3
                 WHEN hotel_type = 'Средний' THEN 2
                 ELSE 1 END) AS pref_rank
    FROM booking_info
    GROUP BY ID_customer, customer_name
)
SELECT
    ID_customer,
    customer_name AS name,
    CASE pref_rank
        WHEN 3 THEN 'Дорогой'
        WHEN 2 THEN 'Средний'
        ELSE 'Дешевый'
    END AS preferred_hotel_type,
    visited_hotels
FROM customer_hotels
ORDER BY pref_rank DESC;