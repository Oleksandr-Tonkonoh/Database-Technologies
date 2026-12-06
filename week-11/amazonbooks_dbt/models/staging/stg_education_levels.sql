SELECT
    TRIM(educationId)::INTEGER AS education_id,
    TRIM(name)::VARCHAR(45) AS education_name
FROM {{source('bronze', 'education_levels')}}