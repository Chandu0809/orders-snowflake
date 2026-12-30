-- Run after the first dbt build, then run dbt build again.
UPDATE demo.raw.customers
SET tier = 'Gold', updated_at = CURRENT_TIMESTAMP()::TIMESTAMP_NTZ
WHERE customer_id <= 100;

INSERT INTO demo.raw.orders
SELECT order_id + 1000000, customer_id, '2026-07-01'::DATE, amount, CURRENT_TIMESTAMP()::TIMESTAMP_NTZ
FROM demo.raw.orders WHERE order_id <= 1000;
