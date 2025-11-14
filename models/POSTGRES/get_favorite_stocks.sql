-- Get unique stock tickers that customers are interested in
SELECT DISTINCT favorite_stock as stock_ticker
FROM customers
ORDER BY favorite_stock;
