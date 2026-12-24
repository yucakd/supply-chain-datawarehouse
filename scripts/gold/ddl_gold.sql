/*
===============================================================================
DDL Script: Create Gold Views 
===============================================================================
Star schema: 7 dimension views + 1 fact view

Grain of fact: one order item 
===============================================================================
*/

USE SupplyChainWarehouse;
GO

-- Customer dimension 
CREATE OR ALTER VIEW gold.dim_customer AS
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    customer_id,
    customer_name,
    customer_segment,
    customer_city,
    customer_state,
    customer_country,
    customer_zipcode
FROM (
    SELECT DISTINCT
        customer_id,
        customer_name,
        customer_segment,
        customer_city,
        customer_state,
        customer_country,
        customer_zipcode
    FROM silver.supply_chain
) AS c;
GO

-- Product dimension 
CREATE OR ALTER VIEW gold.dim_product AS
SELECT
    ROW_NUMBER() OVER (ORDER BY product_card_id) AS product_key,
    product_card_id,
    product_name,
    product_price,
    category_id
FROM (
    SELECT DISTINCT
        product_card_id,
        product_name,
        product_price,
        category_id
    FROM silver.supply_chain
) AS p;
GO

-- Category dimension 
CREATE OR ALTER VIEW gold.dim_category AS
SELECT
    ROW_NUMBER() OVER (ORDER BY category_id) AS category_key,
    category_id,
    category_name,
    department_id
FROM (
    SELECT DISTINCT
        category_id,
        category_name,
        department_id
    FROM silver.supply_chain
) AS c;
GO

-- Department dimension 
CREATE OR ALTER VIEW gold.dim_department AS
SELECT
    ROW_NUMBER() OVER (ORDER BY department_id) AS department_key,
    department_id,
    department_name
FROM (
    SELECT DISTINCT
        department_id,
        department_name
    FROM silver.supply_chain
) AS d;
GO

-- Geography dimension of the order destination 
CREATE OR ALTER VIEW gold.dim_geography AS
SELECT
    ROW_NUMBER() OVER (ORDER BY order_country, order_state, order_city) AS geography_key,
    order_city,
    order_state,
    order_country,
    order_region,
    market
FROM (
    SELECT DISTINCT
        order_city,
        order_state,
        order_country,
        order_region,
        market
    FROM silver.supply_chain
) AS g;
GO

-- Shipping dimension 
CREATE OR ALTER VIEW gold.dim_shipping AS
SELECT
    ROW_NUMBER() OVER (ORDER BY shipping_mode, delivery_status) AS shipping_key,
    shipping_mode,
    delivery_status
FROM (
    SELECT DISTINCT
        shipping_mode,
        delivery_status
    FROM silver.supply_chain
) AS s;
GO

-- Date dimension, used for both order date and shipping date 
-- Month and day names use CHOOSE so they stay English on any server language

CREATE OR ALTER VIEW gold.dim_date AS
SELECT
    YEAR(full_date) * 10000 + MONTH(full_date) * 100 + DAY(full_date) AS date_key,
    full_date,
    YEAR(full_date)                                                   AS year_number,
    DATEPART(QUARTER, full_date)                                      AS quarter_number,
    MONTH(full_date)                                                  AS month_number,
    CHOOSE(MONTH(full_date), 'January', 'February', 'March', 'April', 'May', 'June',
           'July', 'August', 'September', 'October', 'November', 'December') AS month_name,
    DAY(full_date)                                                    AS day_of_month,
    CHOOSE(DATEDIFF(DAY, '19000101', full_date) % 7 + 1,
           'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday') AS day_name
FROM (
    SELECT CAST(order_date AS DATE) AS full_date FROM silver.supply_chain
    UNION
    SELECT CAST(shipping_date AS DATE) FROM silver.supply_chain
) AS d;
GO

-- Fact table, one row per order item 
CREATE OR ALTER VIEW gold.fact_order_items AS
SELECT
    s.order_item_id,
    s.order_id,
    c.customer_key,
    p.product_key,
    g.geography_key,
    sh.shipping_key,
    YEAR(s.order_date) * 10000 + MONTH(s.order_date) * 100 + DAY(s.order_date)             AS order_date_key,
    YEAR(s.shipping_date) * 10000 + MONTH(s.shipping_date) * 100 + DAY(s.shipping_date)    AS shipping_date_key,
    s.payment_type,
    s.order_status,
    CASE WHEN s.order_status IN ('CANCELED', 'SUSPECTED_FRAUD') THEN 0 ELSE 1 END AS is_completed,
    s.order_item_quantity                                                                   AS quantity,
    s.sales,
    s.order_item_discount                                                                   AS discount,
    s.order_item_discount_rate                                                              AS discount_rate,
    s.order_item_total                                                                      AS total_after_discount,
    s.benefit_per_order                                                                     AS profit,
    s.order_item_profit_ratio                                                               AS profit_ratio,
    s.days_for_shipping_real,
    s.days_for_shipment_scheduled,
    s.late_delivery_risk
FROM silver.supply_chain AS s
JOIN gold.dim_customer  AS c  ON s.customer_id     = c.customer_id
JOIN gold.dim_product   AS p  ON s.product_card_id = p.product_card_id
JOIN gold.dim_geography AS g  ON s.order_city      = g.order_city
                             AND s.order_state     = g.order_state
                             AND s.order_country   = g.order_country
JOIN gold.dim_shipping  AS sh ON s.shipping_mode   = sh.shipping_mode
                             AND s.delivery_status = sh.delivery_status;
GO

