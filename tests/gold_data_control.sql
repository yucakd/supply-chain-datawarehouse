-- Row count of each view 
-- fact_rows must equal silver_rows 
SELECT
    (SELECT COUNT(*) FROM gold.dim_customer)    AS dim_customer,
    (SELECT COUNT(*) FROM gold.dim_product)     AS dim_product,
    (SELECT COUNT(*) FROM gold.dim_category)    AS dim_category,
    (SELECT COUNT(*) FROM gold.dim_department)  AS dim_department,
    (SELECT COUNT(*) FROM gold.dim_geography)   AS dim_geography,
    (SELECT COUNT(*) FROM gold.dim_shipping)    AS dim_shipping,
    (SELECT COUNT(*) FROM gold.dim_date)        AS dim_date,
    (SELECT COUNT(*) FROM gold.fact_order_items) AS fact_rows,
    (SELECT COUNT(*) FROM silver.supply_chain)  AS silver_rows;
GO


-- Check NULLs in dim_customer columns (dim_customer sütunlarındaki NULL değerleri kontrol et)
-- CLEAN
SELECT
    COUNT(*)                                                        AS total_rows,
    SUM(CASE WHEN customer_name IS NULL THEN 1 ELSE 0 END)          AS null_name,
    SUM(CASE WHEN customer_segment IS NULL THEN 1 ELSE 0 END)       AS null_segment,
    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END)          AS null_city,
    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END)         AS null_state,
    SUM(CASE WHEN customer_country IS NULL THEN 1 ELSE 0 END)       AS null_country,
    SUM(CASE WHEN customer_zipcode IS NULL THEN 1 ELSE 0 END)       AS null_zipcode
FROM gold.dim_customer;


-- Check NULLs in dim_product
-- CLEAN
-- FINDING: product_status had a single value for all products, removed from the view
SELECT
    COUNT(*)                                                AS total_rows,
    SUM(CASE WHEN product_name IS NULL THEN 1 ELSE 0 END)   AS null_name,
    SUM(CASE WHEN product_price IS NULL THEN 1 ELSE 0 END)  AS null_price,
    SUM(CASE WHEN category_id IS NULL THEN 1 ELSE 0 END)    AS null_category
FROM gold.dim_product;

-- Check orphan keys between gold views 
-- CLEAN
SELECT
    (SELECT COUNT(*) FROM gold.fact_order_items f
        LEFT JOIN gold.dim_date d ON f.order_date_key = d.date_key
        WHERE d.date_key IS NULL)                              AS orphan_order_dates,
    (SELECT COUNT(*) FROM gold.fact_order_items f
        LEFT JOIN gold.dim_date d ON f.shipping_date_key = d.date_key
        WHERE d.date_key IS NULL)                              AS orphan_shipping_dates,
    (SELECT COUNT(*) FROM gold.dim_product p
        LEFT JOIN gold.dim_category c ON p.category_id = c.category_id
        WHERE c.category_id IS NULL)                           AS orphan_categories,
    (SELECT COUNT(*) FROM gold.dim_category c
        LEFT JOIN gold.dim_department d ON c.department_id = d.department_id
        WHERE d.department_id IS NULL)                         AS orphan_departments;