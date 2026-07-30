# movie-analytics-pipeline

A movie analytics project built incrementally across a DataCamp career track. Each stage adds a new layer of tooling on top of the same dataset and database, progressing from raw SQL to a fully automated, dashboarded pipeline.

## Track
1. Associate Data Engineer in SQL ✅ (current)
2. Data Engineer in Python
3. Excel Fundamentals
4. Data Analyst in Power BI
5. Professional Data Engineer in Python

## Data Source
MovieLens ml-latest-small dataset
https://grouplens.org/datasets/movielens/latest/

## Current Stage: Stage 1 (SQL)
- Schema design (normalized: movies, genres, movie_genres, ratings, tags)
- ETL via SQL scripts (DB Browser for SQLite)
- Analysis queries (top rated movies, genre popularity, rating trends, active users, most-tagged movies)

## Repo Structure
sql/
├── schema.sql # table definitions
├── transform/ # scripts to populate normalized tables from raw CSVs
└── analysis/ # analysis queries
data/ # raw MovieLens CSVs (movies.db is gitignored)

## How to Rebuild the Database
1. Download the MovieLens ml-latest-small dataset into `data/`
2. Create a new SQLite database and import the CSVs as `raw_*` tables
3. Run `schema.sql`
4. Run `transform/01` through `04`, in order
5. Explore `analysis/`, or write your own queries

## Roadmap
- **Stage 2 (Python):** Replace manual CSV import with a Python ETL script; pull live enrichment data from the TMDB API
- **Stage 3 (Excel):** Build a report/dashboard from the cleaned data
- **Stage 4 (Power BI):** Interactive dashboard on the same data
- **Stage 5 (Professional Python):** Orchestration (Airflow), testing, and automated scheduling