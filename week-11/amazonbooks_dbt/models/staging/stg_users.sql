SELECT
    TRIM(UserID)::INTEGER AS user_id,
    TRIM(fName)::VARCHAR(45) AS first_name,
    TRIM(lName)::VARCHAR(45) AS last_name,
    TRIM(age)::INTEGER AS age,
    TRIM(gender)::VARCHAR(10) AS gender,
    TRIM(occupationId)::INTEGER AS occupation_id,
    TRIM(educationId)::INTEGER AS education_id
FROM {{source('bronze', 'users')}}