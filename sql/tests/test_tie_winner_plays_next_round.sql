--Must return 0 rows. Any row = a tie winner who is missing from the next round
SELECT t.season, t.stage, t.winner_id
FROM intermediate.int_ucl_ties AS t
LEFT JOIN intermediate.int_ucl_ties AS nxt
    ON t.season = nxt.season
    AND nxt.round_no = t.round_no + 1
    AND t.winner_id IN (nxt.club_a, nxt.club_b)
WHERE t.stage <> 'final'
    AND nxt.season IS NULL
    AND NOT (t.season = 2025 AND t.stage = 'sf');