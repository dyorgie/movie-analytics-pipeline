-- Step 1: Populate the genres lookup table with distinct genre names,
-- splitting the pipe-separated genres column from raw_movies
-- e.g. "Action|Comedy" -> two separate rows: "Action" and "Comedy"

DELETE FROM genres;  -- clear before reload, prevents duplicate accumulation
WITH RECURSIVE split(movie_id, genre, rest) AS (
    SELECT movieId, '', genres || '|'
    FROM raw_movies

    UNION ALL

    SELECT
        movie_id,
        SUBSTR(rest, 1, INSTR(rest, '|') - 1),
        SUBSTR(rest, INSTR(rest, '|') + 1)
    FROM split
    WHERE rest != ''
)
INSERT INTO genres (genre_name)
SELECT DISTINCT genre
FROM split
WHERE genre != '' AND genre != '(no genres listed)';


-- Step 2: Populate the movie_genres bridge table, linking each
-- movie to its genre(s) via genre_id instead of genre text

INSERT INTO movie_genres (movie_id, genre_id)
WITH RECURSIVE split(movie_id, genre, rest) AS (
    SELECT movieId, '', genres || '|'
    FROM raw_movies

    UNION ALL

    SELECT
        movie_id,
        SUBSTR(rest, 1, INSTR(rest, '|') - 1),
        SUBSTR(rest, INSTR(rest, '|') + 1)
    FROM split
    WHERE rest != ''
)
SELECT s.movie_id, g.genre_id
FROM split s
JOIN genres g ON g.genre_name = s.genre
WHERE s.genre != '' AND s.genre != '(no genres listed)';