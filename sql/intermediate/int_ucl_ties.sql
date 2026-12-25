CREATE SCHEMA IF NOT EXISTS intermediate;

CREATE OR REPLACE VIEW intermediate.int_ucl_ties AS
WITH legs AS(
    SELECT season, stage,
        LEAST(home_club_id, away_club_id) AS club_a,
        GREATEST(home_club_id, away_club_id) AS club_b,
        CASE WHEN home_club_id < away_club_id
            THEN home_club_goals ELSE away_club_goals END AS goals_a,
        CASE WHEN home_club_id > away_club_id
            THEN home_club_goals ELSE away_club_goals END AS goals_b
    FROM intermediate.int_ucl_matches
    WHERE leg IS NOT NULL
),
ties AS(
    SELECT season, stage, club_a, club_b,
        SUM(goals_a) AS agg_a,
        SUM(goals_b) AS agg_b,
        COUNT(*) AS n_legs,
        CASE stage
            WHEN 'ko_playoff' THEN 1
            WHEN 'r16' THEN 2
            WHEN 'qf' THEN 3
            WHEN 'sf' THEN 4
            WHEN 'final' THEN 5
    END AS round_no
FROM legs
GROUP BY season, stage, club_a, club_b
),
round_clubs AS(
    SELECT season, round_no, club_a AS club_id
    FROM ties

    UNION ALL

    SELECT season, round_no, club_b AS club_id
    FROM ties
)
SELECT t.*,
    CASE WHEN agg_a > agg_b THEN club_a
        WHEN agg_a < agg_b THEN club_b
        WHEN nxt.club_id IS NOT NULL THEN club_a
        ELSE club_b
    END AS winner_id
FROM ties AS t
LEFT JOIN round_clubs AS nxt
    ON t.season = nxt.season
    AND nxt.round_no = t.round_no + 1
    AND t.club_a = nxt.club_id