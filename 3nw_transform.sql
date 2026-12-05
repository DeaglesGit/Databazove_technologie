\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.sdim_category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_city (
    supplier_id INT PRIMARY KEY,
    city VARCHAR(50),
    postal_code VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_address (
    supplier_id INT PRIMARY KEY,
    address VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_country (
    supplier_id INT PRIMARY KEY,
    country VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.sdim_customer_address (
    customer_id INT PRIMARY KEY,
    address VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS gold.sdim_customer_country (
    customer_id INT PRIMARY KEY,
    country VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.sdim_customer_city (
    customer_id INT PRIMARY KEY,
    city VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.sdim_month (
    date_id INT PRIMARY KEY,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_day (
    date_id INT PRIMARY KEY,
    day INT NOT NULL,
    day_of_week VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_quarter (
    date_id INT PRIMARY KEY,
    quarter VARCHAR(45) NOT NULL,
    quarter_label VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_hour (
    time_id INT PRIMARY KEY,
    hour INT NOT NULL,
    hour_12 INT NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_part_of_day (
    time_id INT PRIMARY KEY,
    part_of_day VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category INT REFERENCES gold.sdim_category (category_id)
);

CREATE TABLE IF NOT EXISTS gold.dim_supplier (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    city_supplier_id INT REFERENCES gold.sdim_supplier_city (supplier_id),
    address_supplier_id INT REFERENCES gold.sdim_supplier_address (supplier_id),
    country_supplier_id INT REFERENCES gold.sdim_supplier_country (supplier_id)
);

CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    address INT REFERENCES gold.sdim_customer_address (customer_id),
    country INT REFERENCES gold.sdim_customer_country (customer_id),
    city INT REFERENCES gold.sdim_customer_city (customer_id)
);

CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_id INT PRIMARY KEY,
    shipper_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    week INT NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL REFERENCES gold.sdim_month (date_id),
    day INT NOT NULL REFERENCES gold.sdim_day (date_id),
    quarter INT NOT NULL REFERENCES gold.sdim_quarter (date_id)
);

CREATE TABLE IF NOT EXISTS gold.dim_time (
    time_id INT PRIMARY KEY,
    minute INT NOT NULL,
    second INT NOT NULL,
    am_pm VARCHAR(2) NOT NULL,
    part_of_day INT NOT NULL REFERENCES gold.sdim_part_of_day (time_id),
    hour INT NOT NULL REFERENCES gold.sdim_hour (time_id)
);

CREATE TABLE IF NOT EXISTS gold.fact_order (
    order_detail_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    quantity INT NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    dim_shipper_shipper_id INT REFERENCES gold.dim_shipper (shipper_id),
    dim_employee_employee_id INT REFERENCES gold.dim_employee (employee_id),
    dim_date_date_id INT NOT NULL REFERENCES gold.dim_date (date_id),
    dim_product_product_id INT NOT NULL REFERENCES gold.dim_product (product_id),
    dim_time_time_id INT NOT NULL REFERENCES gold.dim_time (time_id),
    dim_customer_customer_id INT REFERENCES gold.dim_customer (customer_id),
    dim_supplier_supplier_id INT REFERENCES gold.dim_supplier (supplier_id)
);

CREATE INDEX IF NOT EXISTS idx_fact_order_shipper_id ON gold.fact_order (dim_shipper_shipper_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_employee_id ON gold.fact_order (dim_employee_employee_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_date_id ON gold.fact_order (dim_date_date_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_product_id ON gold.fact_order (dim_product_product_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_time_id ON gold.fact_order (dim_time_time_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_customer_id ON gold.fact_order (dim_customer_customer_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_supplier_id ON gold.fact_order (dim_supplier_supplier_id);


TRUNCATE gold.fact_order,
         gold.dim_product, gold.dim_supplier, gold.dim_customer, gold.dim_employee,
         gold.dim_shipper, gold.dim_date, gold.dim_time,
         gold.sdim_category,
         gold.sdim_supplier_city, gold.sdim_supplier_address, gold.sdim_supplier_country,
         gold.sdim_customer_address, gold.sdim_customer_country, gold.sdim_customer_city,
         gold.sdim_month, gold.sdim_day, gold.sdim_quarter,
         gold.sdim_hour, gold.sdim_part_of_day;

INSERT INTO gold.sdim_category (category_id, category_name)
    SELECT category_id, category_name FROM silver.stg_categories ORDER BY category_id;

INSERT INTO gold.sdim_supplier_city (supplier_id, city, postal_code)
    SELECT supplier_id, city, postal_code FROM silver.stg_suppliers ORDER BY supplier_id;
INSERT INTO gold.sdim_supplier_address (supplier_id, address)
    SELECT supplier_id, address FROM silver.stg_suppliers ORDER BY supplier_id;
INSERT INTO gold.sdim_supplier_country (supplier_id, country)
    SELECT supplier_id, country FROM silver.stg_suppliers ORDER BY supplier_id;

INSERT INTO gold.sdim_customer_address (customer_id, address)
    SELECT customer_id, address FROM silver.stg_customers ORDER BY customer_id;
INSERT INTO gold.sdim_customer_country (customer_id, country)
    SELECT customer_id, country FROM silver.stg_customers ORDER BY customer_id;
INSERT INTO gold.sdim_customer_city (customer_id, city)
    SELECT customer_id, city FROM silver.stg_customers ORDER BY customer_id;

CREATE TEMP TABLE tmp_days AS
    SELECT d::DATE AS full_date, TO_CHAR(d, 'YYYYMMDD')::INT AS date_id
    FROM GENERATE_SERIES(
        (SELECT MIN(order_date)::DATE FROM silver.stg_orders),
        (SELECT MAX(order_date)::DATE FROM silver.stg_orders),
        INTERVAL '1 day'
    ) AS gs(d);

INSERT INTO gold.sdim_month (date_id, month, month_name)
    SELECT date_id, EXTRACT(month FROM full_date)::INT, TRIM(TO_CHAR(full_date, 'Month'))
    FROM tmp_days;

INSERT INTO gold.sdim_day (date_id, day, day_of_week)
    SELECT date_id, EXTRACT(day FROM full_date)::INT, TRIM(TO_CHAR(full_date, 'Day'))
    FROM tmp_days;

INSERT INTO gold.sdim_quarter (date_id, quarter, quarter_label)
    SELECT date_id, EXTRACT(quarter FROM full_date)::INT::TEXT,
           'Q' || EXTRACT(quarter FROM full_date)::INT
    FROM tmp_days;

CREATE TEMP TABLE tmp_seconds AS
    SELECT s AS sec,
           (s / 3600) * 10000 + ((s / 60) % 60) * 100 + s % 60 AS time_id,
           s / 3600 AS hour
    FROM GENERATE_SERIES(0, 86399) AS gs(s);

INSERT INTO gold.sdim_hour (time_id, hour, hour_12)
    SELECT time_id, hour, CASE WHEN hour % 12 = 0 THEN 12 ELSE hour % 12 END
    FROM tmp_seconds;

INSERT INTO gold.sdim_part_of_day (time_id, part_of_day)
    SELECT time_id,
           CASE WHEN hour BETWEEN 5 AND 11 THEN 'morning'
                WHEN hour BETWEEN 12 AND 17 THEN 'afternoon'
                WHEN hour BETWEEN 18 AND 21 THEN 'evening'
                ELSE 'night' END
    FROM tmp_seconds;

INSERT INTO gold.dim_date (date_id, week, year, month, day, quarter)
    SELECT date_id,
           EXTRACT(week FROM full_date)::INT,
           EXTRACT(year FROM full_date)::INT,
           date_id, date_id, date_id
    FROM tmp_days;

INSERT INTO gold.dim_time (time_id, minute, second, am_pm, part_of_day, hour)
    SELECT time_id, (sec / 60) % 60, sec % 60,
           CASE WHEN hour < 12 THEN 'AM' ELSE 'PM' END,
           time_id, time_id
    FROM tmp_seconds;

INSERT INTO gold.dim_product (product_id, product_name, category)
    SELECT product_id, product_name, category_id
    FROM silver.stg_products ORDER BY product_id;

INSERT INTO gold.dim_supplier (supplier_id, supplier_name, city_supplier_id,
                               address_supplier_id, country_supplier_id)
    SELECT supplier_id, supplier_name, supplier_id, supplier_id, supplier_id
    FROM silver.stg_suppliers ORDER BY supplier_id;

INSERT INTO gold.dim_customer (customer_id, customer_name, address, country, city)
    SELECT customer_id, customer_name, customer_id, customer_id, customer_id
    FROM silver.stg_customers ORDER BY customer_id;

INSERT INTO gold.dim_employee (employee_id, last_name, first_name)
    SELECT employee_id, last_name, first_name
    FROM silver.stg_employees ORDER BY employee_id;

INSERT INTO gold.dim_shipper (shipper_id, shipper_name)
    SELECT shipper_id, shipper_name
    FROM silver.stg_shippers ORDER BY shipper_id;

INSERT INTO gold.fact_order (order_detail_id, order_id, quantity, product_price,
                             dim_shipper_shipper_id, dim_employee_employee_id,
                             dim_date_date_id, dim_product_product_id, dim_time_time_id,
                             dim_customer_customer_id, dim_supplier_supplier_id)
    SELECT od.order_detail_id,
           od.order_id,
           od.quantity,
           p.price,
           o.shipper_id,
           o.employee_id,
           TO_CHAR(o.order_date, 'YYYYMMDD')::INT,
           od.product_id,
           TO_CHAR(o.order_date, 'HH24MISS')::INT,
           o.customer_id,
           p.supplier_id
    FROM silver.stg_order_details od
    JOIN silver.stg_orders o ON o.order_id = od.order_id
    JOIN silver.stg_products p ON p.product_id = od.product_id
    ORDER BY od.order_detail_id;