DELETE FROM ratings;  -- clear before reload, prevents duplicate accumulation
INSERT INTO ratings (user_id, movie_id, rating, rated_at)
SELECT userId, movieId, rating, datetime(timestamp, 'unixepoch') AS rated_at
FROM raw_ratings;