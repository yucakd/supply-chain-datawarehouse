/*
===============================================================================
DDL Script: Create Bronze Tables 
===============================================================================
Script Purpose (Amaç):
    Creates the raw bronze table for the DataCo Supply Chain dataset.
    Column order matches the CSV exactly, BULK INSERT maps by position.
===============================================================================
*/

USE SupplyChainWarehouse;
GO

-- Drop the table if it exists
IF OBJECT_ID('bronze.supply_chain', 'U') IS NOT NULL
    DROP TABLE bronze.supply_chain;
GO

-- Raw table, same 53 columns as the CSV 
CREATE TABLE bronze.supply_chain (
    payment_type                  NVARCHAR(50),
    days_for_shipping_real        INT,
    days_for_shipment_scheduled   INT,
    benefit_per_order             FLOAT,
    sales_per_customer            FLOAT,
    delivery_status               NVARCHAR(50),
    late_delivery_risk            INT,
    category_id                   INT,
    category_name                 NVARCHAR(50),
    customer_city                 NVARCHAR(50),
    customer_country              NVARCHAR(50),
    customer_email                NVARCHAR(50),
    customer_fname                NVARCHAR(50),
    customer_id                   INT,
    customer_lname                NVARCHAR(50),
    customer_password             NVARCHAR(50),
    customer_segment              NVARCHAR(50),
    customer_state                NVARCHAR(50),
    customer_street               NVARCHAR(100),
    customer_zipcode              NVARCHAR(50),
    department_id                 INT,
    department_name               NVARCHAR(50),
    latitude                      FLOAT,
    longitude                     FLOAT,
    market                        NVARCHAR(50),
    order_city                    NVARCHAR(100),
    order_country                 NVARCHAR(100),
    order_customer_id             INT,
    order_date                    NVARCHAR(50),   -- raw text, converted in silver 
    order_id                      INT,
    order_item_cardprod_id        INT,
    order_item_discount           FLOAT,
    order_item_discount_rate      FLOAT,
    order_item_id                 INT,
    order_item_product_price      FLOAT,
    order_item_profit_ratio       FLOAT,
    order_item_quantity           INT,
    sales                         FLOAT,
    order_item_total              FLOAT,
    order_profit_per_order        FLOAT,
    order_region                  NVARCHAR(50),
    order_state                   NVARCHAR(100),
    order_status                  NVARCHAR(50),
    order_zipcode                 NVARCHAR(50),
    product_card_id               INT,
    product_category_id           INT,
    product_description           NVARCHAR(50),
    product_image                 NVARCHAR(200),
    product_name                  NVARCHAR(100),
    product_price                 FLOAT,
    product_status                INT,
    shipping_date                 NVARCHAR(50),   -- raw text, converted in silver 
    shipping_mode                 NVARCHAR(50)
);
GO