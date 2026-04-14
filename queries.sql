CREATE DATABASE netflix_project;

USE netflix_project;

CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title VARCHAR(255),
    director VARCHAR(255),
    cast TEXT,
    country VARCHAR(255),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(10),
    duration VARCHAR(50),
    listed_in VARCHAR(255),
    description TEXT
);

SELECT DATABASE();

SHOW TABLES;

SELECT COUNT(*) FROM netflix_titles;

DROP TABLE netflix_titles;

SHOW TABLES;

SELECT COUNT(*) FROM netflix_full_dataset

SELECT type, COUNT(*)
FROM netflix_full_dataset
GROUP BY type;

SELECT * FROM netflix_full_dataset
LIMIT 10;

SELECT 
    COUNT(*) AS total_rows,
    COUNT(director) AS director_count,
    COUNT(cast) AS cast_count,
    COUNT(country) AS country_count,
    COUNT(date_added) AS date_added_count
FROM netflix_full_dataset;

UPDATE netflix_full_dataset
SET director = 'Unknown'
WHERE director IS NULL;

UPDATE netflix_full_dataset
SET cast = 'Unknown'
WHERE cast IS NULL;

UPDATE netflix_full_dataset
SET country = 'Unknown'
WHERE country IS NULL;

SELECT date_added
FROM netflix_full_dataset;

SELECT title, COUNT(*)
FROM netflix_full_dataset
GROUP BY title
HAVING COUNT(*) > 1;

UPDATE netflix_full_dataset
SET type = TRIM(type);

UPDATE netflix_full_dataset
SET country = TRIM(country);

-- Movies vs TV shows Count
SELECT type, COUNT(*)
FROM netflix_full_dataset
GROUP BY type;

-- content by country
SELECT country, COUNT(*) AS total 
FROM netflix_full_dataset
GROUP BY country
ORDER BY total DESC
LIMIT 50;

-- common ratings
SELECT rating, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY rating
ORDER BY total DESC;

-- top genres
SELECT listed_in, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY listed_in
ORDER BY total DESC
LIMIT 20;

-- Movies vs TV show duration 
SELECT type, AVG(duration)
FROM netflix_full_dataset
GROUP BY type;

ALTER TABLE netflix_full_dataset
ADD date_added_new DATE;

-- Content added per year
SELECT YEAR(date_added_new) AS year, COUNT(*) AS total
FROM netflix_full_dataset
GROUP  BY year
ORDER BY year;

-- Longest movie duration
SELECT MAX(CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED)) AS longest_movie_duration
FROM netflix_full_dataset
WHERE type = 'Movie';

-- Top 3 countries with most content
SELECT country, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY country
ORDER BY total DESC
LIMIT 3;

-- movies released each year
SELECT YEAR(release_year) AS year, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY release_year
ORDER BY release_year;

-- Top 5 directors with most content
SELECT director, COUNT(*) AS total
FROM netflix_full_dataset
WHERE director IS NOT NULL
  AND director != 'Unknown'
GROUP BY director
ORDER BY total DESC
LIMIT 5;

-- top 10 actors appearing most
SELECT cast, COUNT(*) AS total
FROM netflix_full_dataset
WHERE cast IS NOT NULL
  AND cast != 'Unknown'
GROUP BY cast
ORDER BY total DESC
LIMIT 10;

-- Average duration of movies
SELECT AVG(CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED)) AS avg_movie_duration
FROM netflix_full_dataset
WHERE type = 'Movie';

-- Titles added in last 5 years
SELECT YEAR(date_added_new) AS year, COUNT(*) AS total
FROM netflix_full_dataset
WHERE YEAR(date_added_new) >= YEAR(CURDATE()) - 5
GROUP BY year
ORDER BY year;

SELECT COUNT(*)
FROM netflix_full_dataset
WHERE date_added_new IS NOT NULL;

SELECT date_added, date_added_new
FROM netflix_full_dataset
LIMIT 10;

UPDATE netflix_full_dataset
SET date_added_new = STR_TO_DATE(TRIM(date_added), '%M %e, %Y')
WHERE date_added IS NOT NULL;

SELECT date_added,
       STR_TO_DATE(TRIM(date_added), '%M %e, %Y') AS converted_date
FROM netflix_full_dataset
LIMIT 10;

SELECT COUNT(*) 
FROM netflix_full_dataset
WHERE date_added_new IS NOT NULL;

SELECT title, director, cast
FROM netflix_full_dataset
WHERE director IS NOT NULL
  AND cast IS NOT NULL
  AND cast LIKE CONCAT('%', director, '%');
  
 -- year with highest content addition 
SELECT YEAR(date_added_new) AS year, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY year
ORDER BY total DESC
LIMIT 1;

SELECT country, COUNT(*) AS total
FROM netflix_full_dataset
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total DESC
LIMIT 5;

-- shift towards TV shows
SELECT YEAR(date_added_new) AS year, type, COUNT(*) AS total
FROM netflix_full_dataset
GROUP BY year, type
ORDER BY year;
