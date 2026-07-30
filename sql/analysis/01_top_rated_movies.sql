--- Initial query ---
SELECT m.title, AVG(r.rating) as rating
FROM ratings AS r
INNER JOIN movies AS m
ON r.movie_id = m.movie_id
GROUP BY m.title
ORDER BY AVG(r.rating) DESC;

--- Modified query ---
SELECT m.title, AVG(r.rating) as rating
FROM ratings AS r
INNER JOIN movies AS m
ON r.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(*) >= 50
ORDER BY AVG(r.rating) DESC
LIMIT 10;

--- Top 10 highest rated movies, requiring atleast 50 ratings ---