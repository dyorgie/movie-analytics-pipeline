-- Populate the normalized movies table from raw_movies,
-- splitting the release year out of the title string
-- e.g. "Toy Story (1995)" -> title: "Toy Story", release_year: 1995

DELETE FROM movies;  -- clear before reload, prevents duplicate accumulation
INSERT INTO movies (movie_id, title, release_year)
SELECT
    movieId,
    TRIM(SUBSTR(title, 1, LENGTH(title) - 7)) AS title,
    CAST(SUBSTR(title, LENGTH(title) - 4, 4) AS INTEGER) AS release_year
FROM raw_movies;