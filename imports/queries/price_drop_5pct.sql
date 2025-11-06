WITH route_mia_jfk AS (
  SELECT r.route_id
  FROM routes r
  JOIN airports ao ON ao.airport_id = r.origin_id
  JOIN airports ad ON ad.airport_id = r.dest_id
  WHERE ao.iata_code = 'MIA' AND ad.iata_code = 'JFK'
),
daily AS (
  SELECT fq.airline_id,
         date_trunc('day', fq.quote_ts)::date AS day,
         AVG(fq.price_usd) AS avg_price
  FROM fare_quotes fq
  WHERE fq.route_id = (SELECT route_id FROM route_mia_jfk)
  GROUP BY fq.airline_id, date_trunc('day', fq.quote_ts)
),
chg AS (
  SELECT d.*,
         LAG(avg_price) OVER (PARTITION BY airline_id ORDER BY day) AS prev_price
  FROM daily d
)
SELECT a.iata_code AS airline, c.day,
       ROUND(((c.avg_price - c.prev_price) / NULLIF(c.prev_price,0) * 100)::numeric, 2) AS pct_change
FROM chg c
JOIN airlines a ON a.airline_id = c.airline_id
WHERE c.prev_price IS NOT NULL
  AND (c.avg_price - c.prev_price) / c.prev_price <= -0.05
ORDER BY c.day DESC, airline;
