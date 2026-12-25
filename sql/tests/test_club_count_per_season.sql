--Must return 0 rows. Any rows = a season with the wrong number of clubs
SELECT season, COUNT(*) AS n_clubs
FROM marts.fct_ucl_club_season
GROUP BY season
HAVING COUNT(*) <> CASE WHEN season > 2023 THEN 36 ELSE 32 END