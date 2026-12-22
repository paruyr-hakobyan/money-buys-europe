CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE VIEW staging.stg_clubs AS
SELECT club_id, name AS club_name,
        domestic_competition_id AS last_league_id,
        last_season
FROM raw.clubs;