\set ON_ERROR_STOP on 
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;


CREATE TABLE gold.dim_users(
    user_id INT NOT NULL UNIQUE,
    gender CHAR(1) NOT NULL CHECK (gender in ('F', 'M')),
    zip_code VARCHAR(10),
    age_group VARCHAR(20) NOT NULL,
    occupation VARCHAR(50) NOT NULL
);


CREATE TABLE gold.dim_movies(
    movie_id INT NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    release_year INT,
    genre_name VARCHAR(200) NOT NULL
);


CREATE TABLE gold.dim_date(
    date_id INT PRIMARY KEY,
    rated_date DATE NOT NULL UNIQUE,
    day INT NOT NULL,
    week INT NOT NULL,
    quarter INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    month_name VARCHAR(10) NOT NULL
);


CREATE TABLE gold.dim_time(
    time_id INT PRIMARY KEY,
    rated_time TIME NOT NULL UNIQUE,
    hour INT NOT NULL,
    minute INT NOT NULL,
    second INT NOT NULL,
    time_of_day VARCHAR(10) NOT NULL
);


CREATE TABLE gold.fact_rating(
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES gold.dim_users(user_id),
    movie_id INT NOT NULL REFERENCES gold.dim_movies(movie_id),
    date_id INT NOT NULL REFERENCES gold.dim_date(date_id),
    time_id INT NOT NULL REFERENCES gold.dim_time(time_id),  
    rating NUMERIC(2, 1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
    rating_count INT NOT NULL,
    rating_percentage NUMERIC(5,2) NOT NULL CHECK (rating_percentage BETWEEN 0 AND 100)
);


CREATE INDEX on gold.fact_rating(user_id);

CREATE INDEX on gold.fact_rating(movie_id);

CREATE INDEX on gold.fact_rating(date_id);

CREATE INDEX on gold.fact_rating(time_id);


BEGIN;

    TRUNCATE gold.fact_rating,
             gold.dim_users,
             gold.dim_date,
             gold.dim_time,
             gold.dim_movies;

    INSERT INTO gold.dim_users (
        user_id,
        gender,
        zip_code,
        age_group,
        occupation
    )
    SELECT u.user_id, u.gender, u.zip_code, 
           COALESCE(a.age_group_name, 'unknown') AS age_group, 
           COALESCE(o.occupation_name, 'unknown') AS occupation
    FROM silver.stg_users u 
    LEFT OUTER JOIN silver.stg_age_group a ON a.age_group_id = u.age 
    LEFT OUTER JOIN silver.stg_occupations o ON o.occupation_id = u.occupation_id
    ORDER BY u.user_id;

    INSERT INTO gold.dim_movies (
        movie_id,
        title,
        release_year,
        genre_name
    )
    SELECT m.movie_id, m.title, m.release_year, 
           COALESCE(g.genre_name, 'unknown') AS genre_name
    FROM silver.stg_movies m 
    LEFT OUTER JOIN( 
        SELECT gm.movie_id, STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name) AS genre_name 
        FROM silver.stg_genres_movies gm
        JOIN silver.stg_genres g on g.genre_id = gm.genre_id GROUP BY gm.movie_id) g 
    ON g.movie_id = m.movie_id 
    ORDER BY m.movie_id;

    INSERT INTO gold.dim_date(
        date_id,
        rated_date,
        day,
        week,
        quarter,
        month,
        year, 
        day_of_week,
        day_name,
        month_name
    )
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
    FROM silver.stg_ratings m
    ORDER BY date_id;

    INSERT INTO gold.dim_time(
        time_id,
        rated_time,
        hour,
        minute,
        second,
        time_of_day
    )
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
    FROM silver.stg_ratings m
    ORDER BY time_id;


    WITH rating_stats AS (
        SELECT movie_id, rating, 
               COUNT(*) AS rating_count_for_value,
               COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY movie_id) AS rating_percentage
        FROM silver.stg_ratings
        GROUP BY movie_id, rating
    ),
    movie_totals AS (
        SELECT movie_id, COUNT(*) AS total_rating_count
        FROM silver.stg_ratings
        GROUP BY movie_id
    )
    INSERT INTO gold.fact_rating(
        rating_id,
        user_id,
        movie_id,
        date_id,
        time_id,  
        rating,
        rating_count,
        rating_percentage
    )
    SELECT r.rating_id, r.user_id, r.movie_id, d.date_id, t.time_id, r.rating, 
           mt.total_rating_count AS rating_count, rs.rating_percentage
    FROM silver.stg_ratings r
    JOIN gold.dim_date d ON d.rated_date = r.rated_at::DATE
    JOIN gold.dim_time t ON t.rated_time = r.rated_at::TIME
    JOIN movie_totals mt ON mt.movie_id = r.movie_id
    JOIN rating_stats rs ON rs.movie_id = r.movie_id AND rs.rating = r.rating;
COMMIT;