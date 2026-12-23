SELECT
  e.Organization_ID,
  TRIM(e.organization) AS organization,
  TRIM(e.Country) AS country,
  TRIM(e.Region) AS region,
  COALESCE(TRIM(m.string_field_1), 'Unknown') AS continent,
  SAFE_CAST(REGEXP_REPLACE(CAST(e.earnings AS STRING), r'[^0-9.-]', '') AS FLOAT64) AS earnings,
  e.streamers,
  e.players,
  e.tournaments,
  e.active_rosters,
  ROUND(
    SAFE_DIVIDE(
      SAFE_CAST(REGEXP_REPLACE(CAST(e.earnings AS STRING), r'[^0-9.-]', '') AS FLOAT64),
      e.tournaments
    ),
    2
  ) AS calc_avg_prize_per_tournament
FROM `big-guild-425319-v3.esports_study.esport_raw` AS e
LEFT JOIN `big-guild-425319-v3.esports_study.country_mapping` AS m
  ON LOWER(TRIM(e.Country)) = LOWER(TRIM(m.string_field_0))
WHERE LOWER(TRIM(e.Entity_Type)) = 'esports organization'
  AND SAFE_CAST(REGEXP_REPLACE(CAST(e.earnings AS STRING), r'[^0-9.-]', '') AS FLOAT64) IS NOT NULL

-- Country Earnings Summary
SELECT
  country,
  region,
  continent,
  COUNT(Organization_ID) AS org_count,
  ROUND(SUM(earnings), 2) AS total_earnings,
  ROUND(AVG(earnings), 2) AS avg_earnings_per_org,
  SUM(active_rosters) AS total_rosters,
  ROUND(AVG(active_rosters), 2) AS avg_rosters_per_org,
  ROUND(SAFE_DIVIDE(SUM(earnings), SUM(active_rosters)), 2) AS earnings_per_roster
FROM `big-guild-425319-v3.esports_study.v_esports_orgs_clean`
GROUP BY country, region, continent