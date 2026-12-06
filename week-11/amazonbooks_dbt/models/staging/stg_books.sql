SELECT
    TRIM(ISBN)::VARCHAR(30) AS ISBN,
    TRIM(Title)::VARCHAR(255) AS title,
    TRIM(Author)::VARCHAR(255) AS author,
    TRIM(Year)::VARCHAR(10) AS release_year,
    TRIM(Publisher)::VARCHAR(30) AS publisher
FROM {{source('bronze', 'books')}}