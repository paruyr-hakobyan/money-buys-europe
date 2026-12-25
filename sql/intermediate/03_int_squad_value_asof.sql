-- Squad value on 1 September of each season, using only valuations up to that date.
-- CAREFUL WITH 2012!!! 2012 has no lineup data, so small clubs' values are too low that season.
CREATE SCHEMA IF NOT EXISTS intermediate;

CREATE OR REPLACE VIEW intermediate.int_squad_value_asof AS
WITH squads AS (
    SELECT m.season, l.club_id, l.player_id
    FROM staging.stg_game_lineups AS l
    JOIN intermediate.int_ucl_matches AS m
        ON l.game_id = m.game_id

    UNION

    SELECT m.season, a.player_club_id AS club_id, a.player_id
    FROM staging.stg_appearances AS a
    JOIN intermediate.int_ucl_matches AS m
        ON a.game_id = m.game_id
),
valued AS (
    SELECT s.season, s.club_id, s.player_id,
        v.market_value_in_eur,
        ROW_NUMBER() OVER (
            PARTITION BY s.season, s.club_id, s.player_id
            ORDER BY v.valuation_date DESC
        ) AS rn
    FROM squads AS s
    LEFT JOIN staging.stg_player_valuations AS v
        ON s.player_id = v.player_id
        AND v.valuation_date <= MAKE_DATE(s.season, 9, 1)
)
SELECT season, club_id,
    SUM(market_value_in_eur) AS squad_value_eur,
    COUNT(*) AS n_players,
    COUNT(market_value_in_eur) AS n_valued
FROM valued
WHERE rn = 1
GROUP BY season, club_id;
