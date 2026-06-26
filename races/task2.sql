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
min_global AS (
    SELECT MIN(average_position) AS min_avg
    FROM car_stats
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
JOIN Classes cl ON cl.class = cs.car_class
JOIN min_global mg
    ON cs.average_position = mg.min_avg
ORDER BY cs.car_name
LIMIT 1;