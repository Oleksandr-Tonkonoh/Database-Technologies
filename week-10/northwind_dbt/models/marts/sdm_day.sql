SELECT
    ROW_NUMBER() OVER(ORDER BY d.Day, d.Day_Of_Week) AS DayID,
    d.Day,
    d.Day_Of_Week
FROM (
    SELECT DISTINCT 
        EXTRACT(DAY FROM o.OrderDate)::INT AS Day,
        TRIM(TO_CHAR(o.OrderDate, 'Day')) AS Day_Of_Week
    FROM {{ref('stg_orders')}} o
) d