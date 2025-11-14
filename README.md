# LuminateWealth AI - MarcoPolo Configuration

This repository contains the MarcoPolo configuration for LuminateWealth AI's data infrastructure.

## Structure

```
luminatewealth-ai-config/
├── tenants/
│   └── default/
│       └── datasources.yaml    # Data source configurations
├── manifests/                   # Pipeline job definitions
├── models/                      # Query files organized by datasource
│   ├── POSTGRES/               # PostgreSQL queries
│   ├── DUCKDB/                 # DuckDB analytics queries
│   └── ATHENA/                 # AWS Athena queries (if needed)
└── README.md
```

## Datasources

### POSTGRES_DEMO
Local PostgreSQL database containing:
- `customers` table with customer information and favorite stocks

### TWELVEDATA_API
Real-time stock market data API providing:
- Current stock prices
- Price quotes with daily changes
- Historical time series data

### DUCKDB
In-memory analytical database for:
- Joining data from multiple sources
- Complex analytics
- Data transformations

## Usage

Once configured in MarcoPolo, you can:

1. List available datasources:
   ```
   list_datasources()
   ```

2. Query the database:
   ```
   query("POSTGRES_DEMO", "models/POSTGRES/get_customers.sql")
   ```

3. Fetch stock data:
   ```
   query("TWELVEDATA_API", "models/API/get_stock_price.json")
   ```

4. Analyze with DuckDB:
   ```
   query("DUCKDB", "models/DUCKDB/customer_stock_analysis.sql")
   ```

## Demo: Stock Alert System

This configuration supports a stock price monitoring demo that:
1. Reads customer favorite stocks from PostgreSQL
2. Fetches real-time prices from TwelveData API
3. Identifies stocks with 5%+ drops
4. Generates personalized alerts for affected customers

See `demo-queries.md` in the parent directory for the full demo flow.
