WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(*) AS race_count
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_avg AS (
    SELECT
        c.class AS car_class,
        AVG(r.position) AS class_avg_position,
        COUNT(DISTINCT c.name) AS car_count
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
JOIN class_avg ca ON ca.car_class = cs.car_class
JOIN Classes cl ON cl.class = cs.car_class
WHERE ca.car_count >= 2
  AND cs.average_position < ca.class_avg_position
ORDER BY cs.car_class, cs.average_position;