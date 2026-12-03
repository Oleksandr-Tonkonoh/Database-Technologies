-- Active: 1790175058178@@127.0.0.1@5432@northwind_dbt
\set ON_ERROR_STOP on
SET client_encoding = 'UTF8';


CREATE SCHEMA IF NOT EXISTS bronze;


CREATE TABLE IF NOT EXISTS bronze.ratings(
    id TEXT,
    user_id TEXT,
    movie_id TEXT,
    rating TEXT,
    rated_at TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.users(
    id TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    zip_code TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.movies(
    id TEXT,
    title TEXT,
    release_year TEXT,
    _source_file TEXT DEFAULT 'movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.occupations(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.age_group(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'age_group.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.genres(
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'genres.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.genres_movies(
    id TEXT,
    movie_id TEXT,
    genre_id TEXT,
    _source_file TEXT DEFAULT 'genres_movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


BEGIN;

TRUNCATE bronze.ratings,
         bronze.users,
         bronze.movies,
         bronze.occupations,
         bronze.age_group,
         bronze.genres,
         bronze.genres_movies;


\COPY bronze.ratings (id, user_id, movie_id, rating, rated_at) FROM 'E:/Python/DB/week-09/Movielens/ratings.csv' CSV HEADER

\COPY bronze.users (id, age, gender, occupation_id, zip_code) FROM 'E:/Python/DB/week-09/Movielens/users.csv' CSV HEADER

\COPY bronze.movies (id, title, release_year) FROM 'E:/Python/DB/week-09/Movielens/movies.csv' CSV HEADER

\COPY bronze.occupations (id, name) FROM 'E:/Python/DB/week-09/Movielens/occupations.csv' CSV HEADER

\COPY bronze.age_group (id, name) FROM 'E:/Python/DB/week-09/Movielens/age_group.csv' CSV HEADER

\COPY bronze.genres (id, name) FROM 'E:/Python/DB/week-09/Movielens/genres.csv' CSV HEADER

\COPY bronze.genres_movies (id, movie_id, genre_id) FROM 'E:/Python/DB/week-09/Movielens/genres_movies.csv' CSV HEADER


COMMIT;