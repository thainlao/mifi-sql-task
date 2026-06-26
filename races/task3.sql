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
        COUNT(*) AS total_races
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.class
),
min_class AS (
    SELECT MIN(class_avg_position) AS min_avg
    FROM class_avg
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country,
    ca.total_races
FROM car_stats cs
JOIN class_avg ca ON ca.car_class = cs.car_class
JOIN Classes cl ON cl.class = cs.car_class
JOIN min_class mc ON ca.class_avg_position = mc.min_avg
ORDER BY cs.car_name;