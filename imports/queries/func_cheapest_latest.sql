CREATE OR REPLACE FUNCTION cheapest_today(origin_iata TEXT, dest_iata TEXT)
RETURNS TABLE(airline TEXT, min_price numeric)
LANGUAGE sql AS $$
  WITH route AS (
    SELECT r.route_id
    FROM routes r
    JOIN airports ao ON ao.airport_id = r.origin_id
    JOIN airports ad ON ad.airport_id = r.dest_id
    WHERE ao.iata_code = origin_iata
      AND ad.iata_code = dest_iata
    LIMIT 1
  ),
  latest_day AS (
    SELECT MAX(fq.quote_ts::date) AS day
    FROM fare_quotes fq
    WHERE fq.route_id = (SELECT route_id FROM route)
  )
  SELECT a.iata_code AS airline,
         MIN(fq.price_usd) AS min_price
  FROM fare_quotes fq
  JOIN airlines a ON a.airline_id = fq.airline_id
  WHERE fq.route_id = (SELECT route_id FROM route)
    AND fq.quote_ts::date = (SELECT day FROM latest_day)
  GROUP BY a.iata_code
  ORDER BY min_price ASC;
$$;
