--Must return 0 rows. Any row = a season without exactly one champion
SELECT season,
    SUM(CASE WHEN stage_reached = 6 THEN 1 ELSE 0 END) AS n_champions
FROM marts.fct_ucl_club_season
GROUP BY season
HAVING n_champions <> 1