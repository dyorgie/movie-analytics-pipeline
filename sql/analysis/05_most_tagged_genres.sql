SELECT m.title, COUNT(*) AS num_genres
FROM movies AS m
JOIN movie_genres AS mg ON m.movie_id = mg.movie_id
GROUP BY m.movie_id, m.title
ORDER BY num_genres DESC
LIMIT 10;