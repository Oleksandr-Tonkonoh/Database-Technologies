SELECT DISTINCT
    TO_CHAR(o.OrderDate, 'HH24MISS')::INT AS TimeID,
    h.HourID,
    p.Part_of_dayID
FROM {{ref('stg_orders')}} o
JOIN {{ref('sdm_hour')}} h
    ON h.HourID = EXTRACT(HOUR FROM o.OrderDate)::INT
JOIN {{ref('sdm_part_of_day')}} p
    ON p.Part_of_dayID =
       CASE
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
           ELSE 1
       END