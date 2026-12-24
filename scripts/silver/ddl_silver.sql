/*
===============================================================================
DDL Script: Create Silver Table 
===============================================================================
Dropped columns: customer_email, customer_password,
product_description (all NULL), product_image,
order_customer_id, order_item_cardprod_id, product_category_id,
order_item_product_price, sales_per_customer, order_profit_per_order (duplicates),
order_zipcode (mostly NULL), customer_street (not needed)
Merged: customer_fname + customer_lname -> customer_name
===============================================================================
*/

USE SupplyChainWarehouse;
GO

-- Create silver schema if missing 
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'silver')
    EXEC('CREATE SCHEMA silver');
GO

-- Drop the table if it exists 
IF OBJECT_ID('silver.supply_chain', 'U') IS NOT NULL
    DROP TABLE silver.supply_chain;
GO

CREATE TABLE silver.supply_chain (
    payment_type                  NVARCHAR(50),
    days_for_shipping_real        INT,
    days_for_shipment_scheduled   INT,
    benefit_per_order             DECIMAL(18,2),
    delivery_status               NVARCHAR(50),
    late_delivery_risk            INT,
    category_id                   INT,
    category_name                 NVARCHAR(50),
    customer_city                 NVARCHAR(50),
    customer_country              NVARCHAR(50),
    customer_name                 NVARCHAR(100),
    customer_id                   INT,
    customer_segment              NVARCHAR(50),
    customer_state                NVARCHAR(50),
    customer_zipcode              NVARCHAR(50),
    department_id                 INT,
    department_name               NVARCHAR(50),
    latitude                      DECIMAL(11,8),
    longitude                     DECIMAL(11,8),
    market                        NVARCHAR(50),
    order_city                    NVARCHAR(100),
    order_country                 NVARCHAR(100),
    order_date                    DATETIME,
    order_id                      INT,
    order_item_discount           DECIMAL(18,2),
    order_item_discount_rate      DECIMAL(10,4),
    order_item_id                 INT,
    order_item_profit_ratio       DECIMAL(10,4),
    order_item_quantity           INT,
    sales                         DECIMAL(18,2),
    order_item_total              DECIMAL(18,2),
    order_region                  NVARCHAR(50),
    order_state                   NVARCHAR(100),
    order_status                  NVARCHAR(50),
    product_card_id               INT,
    product_name                  NVARCHAR(100),
    product_price                 DECIMAL(18,2),
    product_status                INT,
    shipping_date                 DATETIME,
    shipping_mode                 NVARCHAR(50),
    dwh_create_date               DATETIME2 DEFAULT GETDATE()
);
GO