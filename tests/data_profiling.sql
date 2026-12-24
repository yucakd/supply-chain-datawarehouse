USE SupplyChainWarehouse;
GO

-- Check duplicate or NULL PK values 
-- CLEAN
SELECT
    order_item_id,
    COUNT(*) AS count_duplicate_null
FROM bronze.supply_chain
GROUP BY order_item_id
HAVING COUNT(*) > 1 OR order_item_id IS NULL;


-- Check dates that fail conversion
-- CLEAN
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN TRY_CONVERT(DATETIME, order_date, 101) IS NULL THEN 1 ELSE 0 END) AS bad_order_date,
    SUM(CASE WHEN TRY_CONVERT(DATETIME, shipping_date, 101) IS NULL THEN 1 ELSE 0 END) AS bad_shipping_date
FROM bronze.supply_chain;


-- Check redundant column pairs, count of rows that differ 
-- CLEAN
SELECT
    SUM(CASE WHEN customer_id <> order_customer_id THEN 1 ELSE 0 END)                        AS diff_customer_id,
    SUM(CASE WHEN product_card_id <> order_item_cardprod_id THEN 1 ELSE 0 END)               AS diff_product_id,
    SUM(CASE WHEN category_id <> product_category_id THEN 1 ELSE 0 END)                      AS diff_category_id,
    SUM(CASE WHEN product_price <> order_item_product_price THEN 1 ELSE 0 END)               AS diff_price,
    SUM(CASE WHEN sales_per_customer <> order_item_total THEN 1 ELSE 0 END)                  AS diff_total,
    SUM(CASE WHEN benefit_per_order <> order_profit_per_order THEN 1 ELSE 0 END)             AS diff_profit
FROM bronze.supply_chain;


-- Check customers with more than one attribute version 
-- CLEAN
SELECT COUNT(*) AS customers_with_conflict
FROM (
    SELECT customer_id
    FROM bronze.supply_chain
    GROUP BY customer_id
    HAVING COUNT(DISTINCT TRIM(customer_fname)) > 1
        OR COUNT(DISTINCT TRIM(customer_lname)) > 1
        OR COUNT(DISTINCT customer_segment) > 1
        OR COUNT(DISTINCT customer_city) > 1
        OR COUNT(DISTINCT customer_state) > 1
        OR COUNT(DISTINCT customer_country) > 1
        OR COUNT(DISTINCT customer_street) > 1
        OR COUNT(DISTINCT customer_zipcode) > 1
) t;


-- Check products with more than one attribute version 
-- CLEAN
SELECT COUNT(*) AS products_with_conflict
FROM (
    SELECT product_card_id
    FROM bronze.supply_chain
    GROUP BY product_card_id
    HAVING COUNT(DISTINCT TRIM(product_name)) > 1
        OR COUNT(DISTINCT product_price) > 1
        OR COUNT(DISTINCT category_id) > 1
        OR COUNT(DISTINCT product_status) > 1
) t;


-- Check category and department mapping conflicts 
-- CLEAN
SELECT
    (SELECT COUNT(*) FROM (
        SELECT category_id
        FROM bronze.supply_chain
        GROUP BY category_id
        HAVING COUNT(DISTINCT TRIM(category_name)) > 1
            OR COUNT(DISTINCT department_id) > 1
    ) a) AS category_conflicts,
    (SELECT COUNT(*) FROM (
        SELECT department_id
        FROM bronze.supply_chain
        GROUP BY department_id
        HAVING COUNT(DISTINCT TRIM(department_name)) > 1
    ) b) AS department_conflicts;


-- Check geography combinations mapped to more than one region or market 
-- CLEAN
SELECT COUNT(*) AS geography_conflicts
FROM (
    SELECT order_city, order_state, order_country
    FROM bronze.supply_chain
    GROUP BY order_city, order_state, order_country
    HAVING COUNT(DISTINCT order_region) > 1
        OR COUNT(DISTINCT market) > 1
) t;


-- Check NULLs in key and measure columns 
-- CLEAN
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END)                 AS null_order_id,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END)              AS null_customer_id,
    SUM(CASE WHEN product_card_id IS NULL THEN 1 ELSE 0 END)          AS null_product_id,
    SUM(CASE WHEN order_city IS NULL OR order_state IS NULL
              OR order_country IS NULL THEN 1 ELSE 0 END)             AS null_geography,
    SUM(CASE WHEN shipping_mode IS NULL
              OR delivery_status IS NULL THEN 1 ELSE 0 END)           AS null_shipping,
    SUM(CASE WHEN sales IS NULL OR order_item_quantity IS NULL
              OR order_item_discount IS NULL
              OR order_item_total IS NULL
              OR order_profit_per_order IS NULL THEN 1 ELSE 0 END)    AS null_measures
FROM bronze.supply_chain;

SELECT * FROM bronze.supply_chain
SELECT customer_city, count(*) FROM bronze.supply_chain group by customer_city


-- Check values with non-ASCII characters 
SELECT DISTINCT order_country, order_state, order_city
FROM bronze.supply_chain
WHERE order_country COLLATE Latin1_General_BIN LIKE '%[^ -~]%'
   OR order_state   COLLATE Latin1_General_BIN LIKE '%[^ -~]%'
   OR order_city    COLLATE Latin1_General_BIN LIKE '%[^ -~]%';



 -- Check distinct values of categorical columns 
SELECT 'payment_type' AS col, TRIM(payment_type) AS val, COUNT(*) AS cnt FROM bronze.supply_chain GROUP BY TRIM(payment_type)
UNION ALL
SELECT 'delivery_status', TRIM(delivery_status), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(delivery_status)
UNION ALL
SELECT 'order_status', TRIM(order_status), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(order_status)
UNION ALL
SELECT 'customer_segment', TRIM(customer_segment), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(customer_segment)
UNION ALL
SELECT 'market', TRIM(market), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(market)
UNION ALL
SELECT 'order_region', TRIM(order_region), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(order_region)
UNION ALL
SELECT 'shipping_mode', TRIM(shipping_mode), COUNT(*) FROM bronze.supply_chain GROUP BY TRIM(shipping_mode)
ORDER BY col, val;


-- Check hidden trailing character in shipping_mode
-- CLEAN
SELECT
    shipping_mode,
    DATALENGTH(shipping_mode) / 2 AS char_count,
    ASCII(RIGHT(shipping_mode, 1)) AS last_char_code,
    COUNT(*) AS cnt
FROM bronze.supply_chain
GROUP BY shipping_mode, DATALENGTH(shipping_mode), ASCII(RIGHT(shipping_mode, 1));


-- Check negative or zero values in numeric columns
-- CLEAN
SELECT
    SUM(CASE WHEN sales <= 0 THEN 1 ELSE 0 END)                    AS bad_sales,
    SUM(CASE WHEN order_item_quantity <= 0 THEN 1 ELSE 0 END)      AS bad_quantity,
    SUM(CASE WHEN product_price <= 0 THEN 1 ELSE 0 END)            AS bad_price,
    SUM(CASE WHEN order_item_discount < 0 THEN 1 ELSE 0 END)       AS neg_discount,
    SUM(CASE WHEN days_for_shipping_real < 0 THEN 1 ELSE 0 END)    AS neg_ship_days,
    SUM(CASE WHEN order_item_total <= 0 THEN 1 ELSE 0 END)         AS bad_total
FROM bronze.supply_chain;


-- Check shipping date earlier than order date 
-- CLEAN
SELECT COUNT(*) AS shipping_before_order
FROM bronze.supply_chain
WHERE TRY_CONVERT(DATETIME, shipping_date, 101) < TRY_CONVERT(DATETIME, order_date, 101);


-- List distinct order countries 
SELECT DISTINCT TRIM(order_country) AS order_country
FROM bronze.supply_chain
ORDER BY order_country;


-- Check NULL ratio of dropped columns
-- FINDING: product_description is always empty, order_zipcode is mostly NULL, both dropped in silver
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN product_description IS NULL OR TRIM(product_description) = '' THEN 1 ELSE 0 END) AS empty_product_description,
    SUM(CASE WHEN order_zipcode IS NULL OR TRIM(order_zipcode) = '' THEN 1 ELSE 0 END)             AS empty_order_zipcode
FROM bronze.supply_chain;