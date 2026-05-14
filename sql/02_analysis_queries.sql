-- ============================================================
-- SCRIPT SQL : 02_analysis_queries.sql
-- ============================================================

-- ──────────────────────────────────────────────
-- 1. KPI GLOBAUX
-- ──────────────────────────────────────────────
SELECT
    ROUND(SUM(sales)::NUMERIC, 2)          AS total_revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)  AS avg_profit_margin,
    COUNT(DISTINCT order_id)               AS total_orders,
    COUNT(DISTINCT customer_id)            AS total_customers,
    COUNT(DISTINCT product_id)             AS total_products,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id)::NUMERIC, 2) AS avg_order_value
FROM public.sales;


-- ──────────────────────────────────────────────
-- 2. PERFORMANCE PAR ANNÉE
-- ──────────────────────────────────────────────
SELECT
    order_year,
    COUNT(DISTINCT order_id)               AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)   AS margin_pct
FROM public.sales
GROUP BY order_year
ORDER BY order_year;

-- ──────────────────────────────────────────────
-- 3. PERFORMANCE PAR RÉGION
-- ──────────────────────────────────────────────
SELECT
    region,
    COUNT(DISTINCT order_id)               AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)   AS margin_pct,
    ROUND(AVG(shipping_days), 1)           AS avg_shipping_days
FROM public.sales
GROUP BY region
ORDER BY revenue DESC;

-- ──────────────────────────────────────────────
-- 4. TOP 10 PRODUITS LES PLUS RENTABLES
-- ──────────────────────────────────────────────
SELECT
    product_name,
    category,
    sub_category,
    SUM(quantity)                          AS total_qty,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit
FROM public.sales
GROUP BY product_name, category, sub_category
ORDER BY profit DESC
LIMIT 10;

-- ──────────────────────────────────────────────
-- 5. TOP 10 PRODUITS LES MOINS RENTABLES (pertes)
-- ──────────────────────────────────────────────
SELECT
    product_name,
    category,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)   AS margin_pct
FROM public.sales
GROUP BY product_name, category
ORDER BY profit ASC
LIMIT 10;

-- ──────────────────────────────────────────────
-- 6. ANALYSE PAR CATÉGORIE ET SOUS-CATÉGORIE
-- ──────────────────────────────────────────────
SELECT
    category,
    sub_category,
    COUNT(*)                               AS nb_transactions,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)   AS margin_pct,
    ROUND(AVG(discount)*100, 1)            AS avg_discount_pct
FROM public.sales
GROUP BY category, sub_category
ORDER BY category, profit DESC;


-- ──────────────────────────────────────────────
-- 8. TOP 10 CLIENTS PAR CA
-- ──────────────────────────────────────────────
SELECT
    customer_id,
    customer_name,
    segment,
    COUNT(DISTINCT order_id)               AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit
FROM public.sales
GROUP BY customer_id, customer_name, segment
ORDER BY revenue DESC
LIMIT 10;

-- ──────────────────────────────────────────────
-- 9. ÉVOLUTION MENSUELLE DES VENTES (2023)
-- ──────────────────────────────────────────────
SELECT
    order_year,
    order_month,
    TO_CHAR(MIN(order_date), 'Month YYYY') AS month_label,
    COUNT(DISTINCT order_id)               AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue
FROM public.sales
WHERE order_year = (SELECT MAX(order_year) FROM public.sales)
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- ──────────────────────────────────────────────
-- 10. ANALYSE PAR SEGMENT CLIENT
-- ──────────────────────────────────────────────
SELECT
    segment,
    COUNT(DISTINCT customer_id)            AS nb_customers,
    COUNT(DISTINCT order_id)               AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)          AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)         AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)   AS margin_pct,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id)::NUMERIC, 2) AS avg_order_value
FROM public.sales
GROUP BY segment
ORDER BY revenue DESC;

