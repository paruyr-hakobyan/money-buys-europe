--Must return 0 rows. Any row = a club with 2+ games in 1 matchday
WITH club_matchdays AS(
    SELECT season, matchday, home_club_id AS club_id
    FROM intermediate.int_ucl_matches
    WHERE matchday IS NOT NULL

    UNION ALL

    SELECT season, matchday, away_club_id AS club_id
    FROM intermediate.int_ucl_matches
    WHERE matchday IS NOT NULL
)
SELECT season, matchday, club_id, COUNT(*) AS n_games
FROM club_matchdays
GROUP BY season, matchday, club_id
HAVING COUNT(*) > 1