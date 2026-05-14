CREATE TABLE sales (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    state VARCHAR(100),
    country VARCHAR(100),
    market VARCHAR(50),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,

    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(6,3),

    profit DECIMAL(12,2),
    shipping_cost DECIMAL(12,2),

    order_priority VARCHAR(20),
    year INT,

    customer_name_clean VARCHAR(150),
    customer_id VARCHAR(50),

    shipping_days INT,
    order_year INT,
    order_month INT,
    order_quarter INT,
    order_weekday VARCHAR(20),

    profit_margin DECIMAL(10,2),   -- FIXED (important)
    net_sales DECIMAL(12,2),
    revenue_per_unit DECIMAL(12,2),

    is_profitable BOOLEAN
);


CREATE INDEX idx_sales_order_date ON sales(order_date);
CREATE INDEX idx_sales_customer_id ON sales(customer_id);
CREATE INDEX idx_sales_product_id ON sales(product_id);


SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_type = 'BASE TABLE'
ORDER BY table_schema, table_name;


SELECT COUNT(*) FROM public.sales;

SELECT * FROM public.sales LIMIT 5;

-- 3. Vérification des colonnes numériques clés
SELECT
    MIN(order_date)   AS premiere_commande,
    MAX(order_date)   AS derniere_commande,
    MIN(sales)        AS vente_min,
    MAX(sales)        AS vente_max,
    ROUND(SUM(sales)::NUMERIC, 2) AS ca_total,
    ROUND(SUM(profit)::NUMERIC, 2) AS profit_total
FROM public.sales;


-- 5. Distribution par région
SELECT region, COUNT(*) AS nb_lignes
FROM public.sales
GROUP BY region
ORDER BY nb_lignes DESC;


