SELECT DISTINCT
        TO_CHAR(m.rated_at::DATE, 'YYYYMMDD')::INT AS date_id,
        m.rated_at::DATE AS rated_date,
        EXTRACT(DAY FROM m.rated_at)::INT AS day,
        EXTRACT(WEEK FROM m.rated_at)::INT AS week,
        EXTRACT(QUARTER FROM m.rated_at)::INT AS quarter,
        EXTRACT(MONTH FROM m.rated_at)::INT AS month,
        EXTRACT(YEAR FROM m.rated_at)::INT AS year,
        EXTRACT(DOW FROM m.rated_at)::INT AS day_of_week,
        TRIM(TO_CHAR(m.rated_at, 'Day')) AS day_name,
        TRIM(TO_CHAR(m.rated_at, 'Month')) AS month_name
    FROM {{ref('stg_ratings')}} m
    ORDER BY date_id