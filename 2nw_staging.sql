\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS silver;

CREATE OR REPLACE VIEW silver.stg_categories AS
    SELECT category_id,
           TRIM(category_name) AS category_name,
           NULLIF(TRIM(description), '') AS description
    FROM bronze.categories;

CREATE OR REPLACE VIEW silver.stg_customers AS
    SELECT customer_id,
           TRIM(customer_name) AS customer_name,
           NULLIF(TRIM(contact_name), '') AS contact_name,
           NULLIF(TRIM(address), '') AS address,
           NULLIF(TRIM(city), '') AS city,
           NULLIF(TRIM(postal_code), '') AS postal_code,
           NULLIF(TRIM(country), '') AS country
    FROM bronze.customers;

CREATE OR REPLACE VIEW silver.stg_employees AS
    SELECT employee_id,
           TRIM(last_name) AS last_name,
           TRIM(first_name) AS first_name,
           birth_date
    FROM bronze.employees;

CREATE OR REPLACE VIEW silver.stg_orders AS
    SELECT order_id,
           customer_id,
           employee_id,
           order_date,
           shipper_id
    FROM bronze.orders;

CREATE OR REPLACE VIEW silver.stg_order_details AS
    SELECT order_detail_id,
           order_id,
           product_id,
           quantity
    FROM bronze.order_details;

CREATE OR REPLACE VIEW silver.stg_products AS
    SELECT product_id,
           TRIM(product_name) AS product_name,
           supplier_id,
           category_id,
           NULLIF(TRIM(unit), '') AS unit,
           price
    FROM bronze.products;

CREATE OR REPLACE VIEW silver.stg_shippers AS
    SELECT shipper_id,
           TRIM(shipper_name) AS shipper_name,
           NULLIF(TRIM(phone), '') AS phone
    FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.stg_suppliers AS
    SELECT supplier_id,
           TRIM(supplier_name) AS supplier_name,
           NULLIF(TRIM(contact_name), '') AS contact_name,
           NULLIF(TRIM(address), '') AS address,
           NULLIF(TRIM(city), '') AS city,
           NULLIF(TRIM(postal_code), '') AS postal_code,
           NULLIF(TRIM(country), '') AS country
    FROM bronze.suppliers;