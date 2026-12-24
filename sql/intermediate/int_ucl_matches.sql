CREATE SCHEMA IF NOT EXISTS intermediate;

CREATE OR REPLACE VIEW intermediate.int_ucl_matches AS
SELECT * EXCLUDE (competition_id, round_clean),
    CASE
        WHEN stage = 'group'
            THEN CEIL(ROW_NUMBER() OVER (PARTITION BY season, stage ORDER BY date) / 16.0)
        WHEN stage = 'league_phase'
            THEN CEIL(ROW_NUMBER() OVER (PARTITION BY season, stage ORDER BY date) / 18.0)
    END AS matchday
FROM staging.stg_games
WHERE competition_id = 'CL';