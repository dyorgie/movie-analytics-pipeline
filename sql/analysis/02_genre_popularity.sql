--- HAS RATING ---
SELECT g.genre_name, AVG(r.rating), COUNT(*)
FROM ratings AS r
JOIN movie_genres AS mg ON r.movie_id = mg.movie_id
JOIN genres AS g ON mg.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY COUNT(*) DESC;

--- HAS NO RATING ---
SELECT g.genre_name, COUNT(*)
FROM movie_genres AS mg
JOIN genres AS g ON mg.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY COUNT(*) DESC;