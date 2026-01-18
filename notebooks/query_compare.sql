EXPLAIN ANALYZE
SELECT
    st.stage_id,
    t.team_name,
    SUM(p.time + p.bonus - p.penalty) AS team_stage_time,
    string_agg(r.rider_name || ': ' || (p.time + p.bonus - p.penalty), ', ' ORDER BY p.rank) AS top_riders
FROM stage st
JOIN participation p ON st.stage_id = p.stage_id
JOIN rider r ON p.bib = r.bib
JOIN team t ON r.team_name = t.team_name
JOIN country c ON t.team_country_code = c.code
LEFT JOIN exit e ON p.bib = e.bib
WHERE e.bib IS NULL
  AND p.rank <= 3  -- Top 3 per team per stage
GROUP BY st.stage_id, t.team_name
ORDER BY st.stage_id, team_stage_time ASC;


EXPLAIN ANALYZE
SELECT
    ds.stage_id,
    dt.team_name,
    SUM(f.time + f.bonus - f.penalty) AS team_stage_time,
    string_agg(dr.rider_name || ': ' || (f.time + f.bonus - f.penalty), ', ' ORDER BY f.rank) AS top_riders
FROM fact_results f
JOIN dim_stage ds ON f.stage_id = ds.stage_id
JOIN dim_team dt ON f.team_id = dt.team_id
JOIN dim_rider dr ON f.rider_id = dr.rider_id
WHERE (dr.exit_stage_id IS NULL OR ds.stage_id <= dr.exit_stage_id)
  AND f.rank <= 3
GROUP BY ds.stage_id, dt.team_name
ORDER BY ds.stage_id, team_stage_time ASC;

