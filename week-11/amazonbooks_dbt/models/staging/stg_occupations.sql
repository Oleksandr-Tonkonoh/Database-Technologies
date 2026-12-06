SELECT
    TRIM(occupationId)::INTEGER AS occupation_id,
    TRIM(name)::VARCHAR(25) AS occupation_name
FROM {{source('bronze', 'occupations')}}