CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE VIEW staging.stg_games AS
SELECT game_id, competition_id, season, date,
        home_club_id, away_club_id,
        home_club_name, away_club_name,
        home_club_goals, away_club_goals,
        home_club_manager_name, away_club_manager_name,
        LOWER(TRIM(round)) AS round_clean,
        rm.stage, rm.leg
FROM raw.games AS g 
LEFT JOIN seeds.round_map AS rm 
    ON LOWER(TRIM(g.round)) = rm.raw_round;
