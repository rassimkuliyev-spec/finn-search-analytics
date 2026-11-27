WITH ranked AS (
  SELECT CASE WHEN Depth <= 3 THEN '1-3' WHEN Depth <= 9 THEN '4-9' ELSE '10-25' END AS depth_band, Rank
  FROM read_csv_auto('events.csv')
  WHERE Channel = 'Search' AND Outcome = 'Ranked'
)
SELECT depth_band, COUNT(*) AS ranked_clicks,
       COUNT(*) FILTER (WHERE Rank BETWEEN 1 AND 3) AS top_three_clicks,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Rank BETWEEN 1 AND 3) / COUNT(*), 1) AS top_three_pct
FROM ranked GROUP BY depth_band ORDER BY MIN(CASE depth_band WHEN '1-3' THEN 1 WHEN '4-9' THEN 2 ELSE 3 END);
