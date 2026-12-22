CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE VIEW staging.stg_player_valuations AS
SELECT player_id, date AS valuation_date,
        market_value_in_eur,
        current_club_id AS club_id_at_valuation
FROM raw.player_valuations;