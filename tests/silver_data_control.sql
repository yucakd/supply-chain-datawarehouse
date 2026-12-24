-- Check row count between bronze and silver
-- CLEAN: both 180519
SELECT
    (SELECT COUNT(*) FROM bronze.supply_chain) AS bronze_rows,
    (SELECT COUNT(*) FROM silver.supply_chain) AS silver_rows;

-- Check countries still with non-English characters 
-- CLEAN
SELECT DISTINCT order_country, customer_country
FROM silver.supply_chain
WHERE order_country    COLLATE Latin1_General_BIN LIKE '%[^ -~]%'
   OR customer_country COLLATE Latin1_General_BIN LIKE '%[^ -~]%'
   OR customer_country = N'EE. UU.';


-- Check transformed columns in silver
-- CLEAN
SELECT
    SUM(CASE WHEN order_date IS NULL OR shipping_date IS NULL THEN 1 ELSE 0 END) AS null_dates,
    SUM(CASE WHEN customer_name IS NULL OR customer_name = '' THEN 1 ELSE 0 END) AS empty_customer_name,
    SUM(CASE WHEN order_region LIKE '%  %' THEN 1 ELSE 0 END)                    AS double_space_region,
    SUM(CASE WHEN customer_name LIKE '% ' OR customer_name LIKE ' %' THEN 1 ELSE 0 END) AS untrimmed_name
FROM silver.supply_chain;


