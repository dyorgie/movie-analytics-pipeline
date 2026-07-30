--- INITIAL QUERY ---
SELECT user_id, COUNT(*)
FROM ratings
GROUP BY user_id
ORDER BY COUNT(*);

--- REVISED QUERY ---
SELECT user_id, COUNT(*) AS num_ratings
FROM ratings
GROUP BY user_id
ORDER BY COUNT(*) DESC
LIMIT 10;