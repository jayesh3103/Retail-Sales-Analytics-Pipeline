

-- Create Database
CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;

-- ============================================================
-- Table: sales_data
-- Description: Main fact table storing all sales transactions
-- ============================================================
DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    order_id        VARCHAR(20)     NOT NULL,
    order_date      DATE            NOT NULL,
    ship_date       DATE,
    ship_mode       VARCHAR(30),
    customer_id     VARCHAR(20)     NOT NULL,
    customer_name   VARCHAR(100),
    segment         VARCHAR(30),
    country         VARCHAR(50),
    city            VARCHAR(50),
    state           VARCHAR(50),
    postal_code     VARCHAR(10),
    region          VARCHAR(30),
    product_id      VARCHAR(20)     NOT NULL,
    category        VARCHAR(50),
    sub_category    VARCHAR(50),
    product_name    VARCHAR(200),
    sales           DECIMAL(12, 4),
    quantity        INT,
    discount        DECIMAL(5, 2),
    profit          DECIMAL(12, 4),
    PRIMARY KEY (order_id, product_id)
);

-- ============================================================
-- Table: dim_customers
-- Description: Dimension table for customer details
-- ============================================================
DROP TABLE IF EXISTS dim_customers;

CREATE TABLE dim_customers (
    customer_id     VARCHAR(20)     PRIMARY KEY,
    customer_name   VARCHAR(100),
    segment         VARCHAR(30),
    country         VARCHAR(50),
    city            VARCHAR(50),
    state           VARCHAR(50),
    region          VARCHAR(30)
);

-- ============================================================
-- Table: dim_products
-- Description: Dimension table for product details
-- ============================================================
DROP TABLE IF EXISTS dim_products;

CREATE TABLE dim_products (
    product_id      VARCHAR(20)     PRIMARY KEY,
    product_name    VARCHAR(200),
    category        VARCHAR(50),
    sub_category    VARCHAR(50)
);

-- ============================================================
-- Table: dim_date
-- Description: Date dimension table for time-series analysis
-- ============================================================
DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_date (
    date_key        DATE            PRIMARY KEY,
    day             INT,
    month           INT,
    month_name      VARCHAR(20),
    quarter         INT,
    year            INT,
    day_of_week     VARCHAR(15),
    is_weekend      BOOLEAN
);

-- Confirmation Message
SELECT 'Tables created successfully!' AS Status;
