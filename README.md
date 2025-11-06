cd ~/Desktop/flight-fare-intel
cat > README.md << 'EOF'
# Flight Fare Intelligence (Docker + Postgres)

A simple SQL analytics project you can run in Docker:
- Postgres 16 + Adminer UI
- Normalized schema (airlines, airports, routes, fare_quotes)
- CSV import via Docker volume (/imports)
- Analytics: moving averages, volatility, price-drop detector
- Materialized view for daily rollups
- Helper functions: `cheapest_today`, `cheapest_on`

## Quickstart
```bash
docker compose up -d
docker exec -it ffi-postgres psql -U ffi -d ffi
