SELECT DISTINCT round_clean
FROM staging.stg_games
WHERE competition_id = 'CL'
    AND stage IS NULL;