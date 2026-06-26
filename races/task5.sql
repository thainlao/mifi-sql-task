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
class_stats AS (
    SELECT
        car_class,
        COUNT(*) AS total_races,
        SUM(CASE WHEN average_position > 3.0 THEN 1 ELSE 0 END) AS low_position_count
    FROM car_stats
    GROUP BY car_class
),
max_class AS (
    SELECT MAX(low_position_count) AS max_cnt
    FROM class_stats
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country,
    cls.total_races,
    cls.low_position_count
FROM car_stats cs
JOIN class_stats cls ON cls.car_class = cs.car_class
JOIN Classes cl ON cl.class = cs.car_class
JOIN max_class mc ON cls.low_position_count = mc.max_cnt
WHERE cs.car_class IN (
    SELECT car_class FROM class_stats WHERE low_position_count = mc.max_cnt
)
ORDER BY cls.low_position_count DESC;