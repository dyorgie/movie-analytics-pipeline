DELETE FROM tags;  -- clear before reload, prevents duplicate accumulation
INSERT INTO tags (user_id, movie_id, tag, tagged_at)
SELECT userId, movieId, tag, datetime(timestamp, 'unixepoch') AS tagged_at
FROM raw_tags;