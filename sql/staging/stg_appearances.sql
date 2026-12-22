CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE VIEW staging.stg_appearances AS
SELECT appearance_id, game_id, player_id,
        player_club_id, competition_id, date,
        minutes_played, goals, assists,
        yellow_cards, red_cards
FROM raw.appearances;
