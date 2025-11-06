WITH route_mia_jfk AS (
  SELECT r.route_id
  FROM routes r
  JOIN airports ao ON ao.airport_id = r.origin_id
  JOIN airports ad ON ad.airport_id = r.dest_id
  WHERE ao.iata_code='MIA' AND ad.iata_code='JFK'
)
SELECT a.iata_code AS airline, m.day, m.n_quotes, m.min_price, m.max_price,
       ROUND(m.avg_price::numeric,2) AS avg_price
FROM mv_route_airline_daily m
JOIN airlines a ON a.airline_id = m.airline_id
WHERE m.route_id = (SELECT route_id FROM route_mia_jfk)
ORDER BY m.day, airline;
