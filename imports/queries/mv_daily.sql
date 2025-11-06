CREATE MATERIALIZED VIEW IF NOT EXISTS mv_route_airline_daily AS
SELECT fq.route_id, fq.airline_id,
       date_trunc('day', fq.quote_ts)::date AS day,
       COUNT(*)  AS n_quotes,
       MIN(price_usd) AS min_price,
       MAX(price_usd) AS max_price,
       AVG(price_usd) AS avg_price
FROM fare_quotes fq
GROUP BY 1,2,3;
CREATE INDEX IF NOT EXISTS idx_mv_route_airline_day
  ON mv_route_airline_daily(route_id, airline_id, day);
