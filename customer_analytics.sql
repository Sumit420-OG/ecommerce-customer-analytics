-- E-commerce Customer Analytics: SQL starter
-- Dialect: PostgreSQL. Review types and constraints against the actual CSV.
CREATE TABLE IF NOT EXISTS customers (
    customer_id              VARCHAR(100) PRIMARY KEY,
    customer_name            VARCHAR(255),
    customer_age             INTEGER,
    gender                   VARCHAR(50),
    customer_segment         VARCHAR(100),
    customer_acquisition_cost NUMERIC(12,2),
    customer_city            VARCHAR(150),
    customer_state           VARCHAR(150),
    customer_country         VARCHAR(150),
    region                   VARCHAR(100)
);

-- After importing the CSV, validate the data:
SELECT COUNT(*) AS customer_records FROM customers;
SELECT COUNT(DISTINCT customer_id) AS unique_customers FROM customers;
SELECT gender, COUNT(*) AS customers,
       ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM customers), 0), 2) AS share_pct
FROM customers GROUP BY gender ORDER BY customers DESC;

SELECT customer_segment, COUNT(*) AS customers,
       ROUND(AVG(customer_acquisition_cost), 2) AS average_cac,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY customer_acquisition_cost), 2) AS median_cac
FROM customers GROUP BY customer_segment ORDER BY average_cac DESC;

SELECT region, COUNT(*) AS customers,
       ROUND(AVG(customer_acquisition_cost), 2) AS average_cac
FROM customers GROUP BY region ORDER BY customers DESC;

SELECT customer_state, COUNT(*) AS customers
FROM customers GROUP BY customer_state ORDER BY customers DESC LIMIT 10;

-- Data quality checks
SELECT COUNT(*) AS rows_with_missing_customer_id
FROM customers WHERE customer_id IS NULL;
SELECT customer_id, COUNT(*) AS occurrences
FROM customers GROUP BY customer_id HAVING COUNT(*) > 1;
