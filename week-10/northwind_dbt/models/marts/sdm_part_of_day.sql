SELECT
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
        ELSE 1
    END AS Part_of_dayID,

    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 'morning'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS part_of_day
FROM (
    SELECT DISTINCT OrderDate
    FROM {{ref('stg_orders')}}
) o
GROUP BY
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
        ELSE 1
    END,
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 'morning'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END