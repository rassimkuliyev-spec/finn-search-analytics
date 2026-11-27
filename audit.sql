-- DuckDB: execute from the directory containing events.csv.
WITH events AS (SELECT * FROM read_csv_auto('events.csv') WHERE Channel='Search')
SELECT count(*) AS searches,
       count(*) FILTER (WHERE Outcome='NoClick') AS no_click,
       count(*) FILTER (WHERE Outcome='Unresolved') AS unresolved,
       count(*) FILTER (WHERE Outcome='Ranked') AS ranked,
       count(*) FILTER (WHERE Rank BETWEEN 1 AND 3) AS top3,
       count(*) FILTER (WHERE Rank BETWEEN 1 AND 3) * 1.0 /
       count(*) FILTER (WHERE Outcome='Ranked') AS top3_share
FROM events;

WITH events AS (SELECT * FROM read_csv_auto('events.csv') WHERE Channel='Search')
SELECT COUNT(*) FILTER (WHERE Depth >= 10) AS reached_rank_10, COUNT(*) FILTER (WHERE Depth >= 24) AS reached_rank_24 FROM events;
