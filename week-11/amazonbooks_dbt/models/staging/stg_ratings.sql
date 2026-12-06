SELECT
    TRIM(ISBN)::VARCHAR(30) AS ISBN,
    TRIM(UserID)::INTEGER AS user_id,
    TRIM(rating)::DECIMAL AS rating,
    TRIM(datetime)::TIMESTAMP AS rating_datetime
FROM {{source('bronze', 'ratings')}}