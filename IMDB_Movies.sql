-- =====================================================================
-- PRSQ-02  IMDB Movies: problem queries
-- =====================================================================

-- ---------------------------------------------------------------------
-- a) All data about movies
SELECT * FROM movies;

-- b) All data about directors
SELECT * FROM directors;

-- c) How many movies are present
SELECT COUNT(*) AS total_movies FROM movies;

-- d) Find James Cameron, Luc Besson and John Woo
SELECT *
FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- e) Directors whose name starts with S
SELECT *
FROM directors
WHERE name LIKE 'S%';

-- f) Count female directors
SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 1;

-- g) Name of the 10th woman director
SELECT name
FROM directors
WHERE gender = 1
ORDER BY id
LIMIT 1 OFFSET 9;
-- If "the 10th first women directors" means the first 10 women directors:
SELECT name
FROM directors
WHERE gender = 1
ORDER BY id
LIMIT 10;

-- h) The 3 most popular movies
SELECT title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- i) The 3 most bankable movies (bankable = profit = revenue - budget)
SELECT title, budget, revenue, (revenue - budget) AS profit
FROM movies
ORDER BY profit DESC
LIMIT 3;

-- j) Highest average vote among movies released since 1 Jan 2000
SELECT title, vote_average, release_date
FROM movies
WHERE release_date >= '2000-01-01'
  AND vote_average = (SELECT MAX(vote_average)
                      FROM movies
                      WHERE release_date >= '2000-01-01');

-- k) Movies directed by Brenda Chapman
SELECT m.title, m.release_date
FROM movies m
JOIN directors d ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- l) Director who made the most movies (tie-safe)
SELECT d.name, COUNT(*) AS movie_count
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.id, d.name
HAVING COUNT(*) = (SELECT MAX(c)
                   FROM (SELECT COUNT(*) AS c FROM movies GROUP BY director_id) t);

-- m) Most bankable director (total profit = sum of revenue - budget)
SELECT d.name,
       COUNT(*)                      AS movies,
       SUM(m.revenue - m.budget)     AS total_profit
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.id, d.name
ORDER BY total_profit DESC
LIMIT 1;