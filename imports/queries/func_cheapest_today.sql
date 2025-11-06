CREATE OR REPLACE FUNCTION cheapest_today(origin_iata TEXT, dest_iata TEXT)
RETURNS TABLE(airline TEXT, min_price numeric)
LANGUAGE sql AS $$
  SELECT a.iata_code AS airline,
         MIN(fq.price_usd) AS min_price
  FROM airports ao
  JOIN airports ad ON TRUE
  JOIN routes r ON r.origin_id = ao.airport_id AND r.dest_id = ad.airport_id
  JOIN fare_quotes fq ON fq.route_id = r.route_id
  JOIN airlines a ON a.airline_id = fq.airline_id
  WHERE ao.iata_code = origin_iata
    AND ad.iata_code = dest_iata
    AND fq.quote_ts::date = CURRENT_DATE
  GROUP BY a.iata_code
  ORDER BY min_price ASC;
$$;
