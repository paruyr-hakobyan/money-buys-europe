--Must return 0 rows. Any row = a UCL round label missing from round_map.csv
SELECT DISTINCT round_clean
FROM staging.stg_games
WHERE competition_id = 'CL'
    AND stage IS NULL;