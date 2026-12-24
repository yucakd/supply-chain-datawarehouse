/*
===============================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
===============================================================================
Usage : EXEC silver.load_silver;

Steps inside the procedure :
1. Empty the table before loading 
2. Load cleaned data: TRIM text, empty to NULL, text dates to DATETIME,
   merge names, translate countries
3. Row count check
===============================================================================
*/

USE SupplyChainWarehouse;
GO

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
    TRUNCATE TABLE silver.supply_chain;

    INSERT INTO silver.supply_chain (
        payment_type,
        days_for_shipping_real,
        days_for_shipment_scheduled,
        benefit_per_order,
        delivery_status,
        late_delivery_risk,
        category_id,
        category_name,
        customer_city,
        customer_country,
        customer_name,
        customer_id,
        customer_segment,
        customer_state,
        customer_zipcode,
        department_id,
        department_name,
        latitude,
        longitude,
        market,
        order_city,
        order_country,
        order_date,
        order_id,
        order_item_discount,
        order_item_discount_rate,
        order_item_id,
        order_item_profit_ratio,
        order_item_quantity,
        sales,
        order_item_total,
        order_region,
        order_state,
        order_status,
        product_card_id,
        product_name,
        product_price,
        product_status,
        shipping_date,
        shipping_mode
    )
    SELECT
        TRIM(payment_type),
        days_for_shipping_real,
        days_for_shipment_scheduled,
        benefit_per_order,
        TRIM(delivery_status),
        late_delivery_risk,
        category_id,
        TRIM(category_name),
        TRIM(customer_city),
        CASE WHEN TRIM(customer_country) = N'EE. UU.' THEN N'United States' ELSE TRIM(customer_country) END,
        CONCAT_WS(' ', TRIM(customer_fname), NULLIF(TRIM(customer_lname), '')),
        customer_id,
        TRIM(customer_segment),
        TRIM(customer_state),
        NULLIF(TRIM(customer_zipcode), ''),
        department_id,
        TRIM(department_name),
        latitude,
        longitude,
        TRIM(market),
        TRIM(order_city),
        COALESCE(t.country_english, TRIM(b.order_country)),
        TRY_CONVERT(DATETIME, order_date, 101),
        order_id,
        order_item_discount,
        order_item_discount_rate,
        order_item_id,
        order_item_profit_ratio,
        order_item_quantity,
        sales,
        order_item_total,
        REPLACE(TRIM(order_region), '  ', ' '),
        TRIM(order_state),
        TRIM(order_status),
        product_card_id,
        TRIM(product_name),
        product_price,
        product_status,
        TRY_CONVERT(DATETIME, shipping_date, 101),
        TRIM(shipping_mode)
    FROM bronze.supply_chain AS b
    LEFT JOIN silver.country_translation AS t
        ON TRIM(b.order_country) = t.country_original;

    SELECT COUNT(*) AS silver_row_count FROM silver.supply_chain;
END;
GO