-- One row per club per UCL season
-- stage_reached: 0 group/league phase, 1 playoff, 2 last 16, 3 quarter, 4 semi, 5 lost final, 6 champion
CREATE SCHEMA IF NOT EXISTS marts;

CREATE OR REPLACE TABLE marts.fct_ucl_club_season AS
WITH progress AS (
        SELECT season, club_a AS club_id,
            CASE WHEN winner_id = club_a THEN round_no + 1 ELSE round_no
            END AS stage_reached
        FROM intermediate.int_ucl_ties

        UNION ALL

        SELECT season, club_b AS club_id,
            CASE WHEN winner_id = club_b THEN round_no + 1 ELSE round_no
            END AS stage_reached
        FROM intermediate.int_ucl_ties
    ),
    furthest AS (
        SELECT season, club_id,
            MAX(stage_reached) AS stage_reached
        FROM progress
        GROUP BY season, club_id
    ),
    names AS(
        SELECT DISTINCT home_club_id AS club_id, home_club_name AS club_name
        FROM intermediate.int_ucl_matches
    )
    SELECT sv.season, sv.club_id, n.club_name,
        c.last_league_id AS league_id,
        sv.squad_value_eur, sv.n_players, sv.n_valued,
        CASE WHEN w.club_id IS NOT NULL THEN 6
            ELSE COALESCE(f.stage_reached, 0)
        END AS stage_reached,
        RANK() OVER(
            PARTITION BY sv.season
            ORDER BY sv.squad_value_eur DESC
        ) AS value_rank
    FROM intermediate.int_squad_value_asof AS sv
    LEFT JOIN names AS n 
        ON sv.club_id = n.club_id
    LEFT JOIN furthest AS f
        ON sv.club_id = f.club_id AND sv.season = f.season
    LEFT JOIN staging.stg_clubs AS c
        ON sv.club_id = c.club_id
    LEFT JOIN seeds.ucl_winners AS w
        ON sv.club_id = w.club_id AND sv.season = w.season