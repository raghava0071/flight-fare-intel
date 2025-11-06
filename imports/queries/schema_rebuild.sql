CREATE TABLE IF NOT EXISTS airlines (
  airline_id SERIAL PRIMARY KEY,
  iata_code  VARCHAR(3) UNIQUE NOT NULL,
  name       TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS airports (
  airport_id SERIAL PRIMARY KEY,
  iata_code  VARCHAR(3) UNIQUE NOT NULL,
  city       TEXT NOT NULL,
  country    TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS routes (
  route_id  SERIAL PRIMARY KEY,
  origin_id INT NOT NULL REFERENCES airports(airport_id),
  dest_id   INT NOT NULL REFERENCES airports(airport_id),
  UNIQUE (origin_id, dest_id)
);
CREATE TABLE IF NOT EXISTS fare_quotes (
  quote_id   SERIAL PRIMARY KEY,
  route_id   INT NOT NULL REFERENCES routes(route_id),
  airline_id INT NOT NULL REFERENCES airlines(airline_id),
  quote_ts   TIMESTAMP NOT NULL,
  price_usd  NUMERIC(10,2) NOT NULL CHECK (price_usd > 0),
  source     TEXT DEFAULT 'manual'
);
CREATE INDEX IF NOT EXISTS idx_fare_quotes_route_ts ON fare_quotes(route_id, quote_ts);
DROP TABLE IF EXISTS st_db1b_sample;
CREATE TABLE st_db1b_sample (
  origin      TEXT,
  dest        TEXT,
  airline     TEXT,
  quote_date  DATE,
  price_usd   NUMERIC(10,2)
);
INSERT INTO airlines (iata_code, name) VALUES
('TK','Turkish Airlines'), ('UA','United Airlines'), ('DL','Delta Air Lines')
ON CONFLICT (iata_code) DO NOTHING;
INSERT INTO airports (iata_code, city, country) VALUES
('MIA','Miami','USA'), ('IST','Istanbul','Turkey'), ('JFK','New York','USA')
ON CONFLICT (iata_code) DO NOTHING;
INSERT INTO routes (origin_id, dest_id)
SELECT ao.airport_id, ad.airport_id
FROM airports ao JOIN airports ad ON true
WHERE (ao.iata_code, ad.iata_code) IN (('MIA','IST'), ('MIA','JFK'))
ON CONFLICT DO NOTHING;
