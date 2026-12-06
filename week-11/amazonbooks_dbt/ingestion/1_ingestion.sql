\set ON_ERROR_STOP on


CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.books (
    ISBN TEXT,
    Title TEXT,
    Author TEXT,
    Year TEXT,
    Publisher TEXT,
    _source_file TEXT DEFAULT 'books.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.education_levels (
    educationId TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'education_levels.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.occupations (
    occupationId TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    ISBN TEXT,
    UserID TEXT,
    rating TEXT,
    datetime TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.users (
    UserID TEXT,
    fName TEXT,
    lName TEXT,
    age TEXT,
    gender TEXT,
    occupationId TEXT,
    educationId TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);



BEGIN;

TRUNCATE
    bronze.occupations,
    bronze.education_levels,
    bronze.books,
    bronze.users,
    bronze.ratings;


\COPY bronze.occupations (occupationId, name) FROM 'ingestion/data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.education_levels (educationId, name) FROM 'ingestion/data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.books (ISBN, Title, Author, Year, Publisher) FROM 'ingestion/data/books.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.ratings (ISBN, UserID, rating, datetime) FROM 'ingestion/data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.users (UserID, fName, lName, age, gender, occupationId, educationId) FROM 'ingestion/data/users.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;


