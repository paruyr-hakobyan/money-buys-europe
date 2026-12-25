CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE VIEW staging.stg_game_lineups AS
SELECT game_id, player_id, club_id, type AS lineup_type
FROM raw.game_lineups;
