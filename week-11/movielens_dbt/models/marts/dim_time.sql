SELECT DISTINCT
        TO_CHAR(m.rated_at, 'HH24MISS')::INT AS time_id,
        m.rated_at::TIME AS rated_time,
        EXTRACT(HOUR FROM m.rated_at)::INT AS hour,
        EXTRACT(MINUTE FROM m.rated_at)::INT AS minute,
        EXTRACT(SECOND FROM m.rated_at)::INT AS second,
        CASE 
            WHEN EXTRACT(HOUR FROM m.rated_at) BETWEEN 5 AND 11 THEN 'morning'
            WHEN EXTRACT(HOUR FROM m.rated_at) BETWEEN 12 AND 17 THEN 'afternoon'
            WHEN EXTRACT(HOUR FROM m.rated_at) BETWEEN 18 AND 21 THEN 'evening'
            ELSE 'night'
        END AS time_of_day
    FROM {{ref('stg_ratings')}} m
    ORDER BY time_id