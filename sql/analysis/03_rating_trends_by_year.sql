--- average rating ---
SELECT strftime('%Y', r.rated_at) AS rating_year, AVG(rating)
FROM ratings AS r
GROUP BY rating_year
ORDER BY rating_year;

--- rating count ---
SELECT strftime('%Y', r.rated_at) AS rating_year, COUNT(rating)
FROM ratings AS r
GROUP BY rating_year
ORDER BY rating_year;


--- combined query ---

SELECT
    strftime('%Y', r.rated_at) AS rating_year,
    AVG(rating) AS avg_rating,
    COUNT(rating) AS num_ratings
FROM ratings AS r
GROUP BY rating_year
ORDER BY rating_year;