SELECT
    ROW_NUMBER() OVER (ORDER BY ISBN) AS book_key,
    ISBN,
    title,
    author,
    release_year,
    publisher
FROM {{ ref('stg_books') }}