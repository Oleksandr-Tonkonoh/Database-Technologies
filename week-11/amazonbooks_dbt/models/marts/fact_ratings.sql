WITH ratings AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY user_id, ISBN, rating_datetime, rating
        ) AS rating_id,
        user_id,
        ISBN,
        rating,
        rating_datetime::DATE AS rating_date
    FROM {{ ref('stg_ratings') }}
)

SELECT
    r.rating_id,
    u.user_key,
    b.book_key,
    d.date_key,
    r.rating
FROM ratings AS r
INNER JOIN {{ ref('dim_user') }} AS u ON r.user_id = u.user_id
INNER JOIN {{ ref('dim_book') }} AS b ON r.ISBN = b.ISBN
INNER JOIN {{ ref('dim_date') }} AS d ON r.rating_date = d.date