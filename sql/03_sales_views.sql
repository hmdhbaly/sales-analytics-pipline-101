-- ============================================================
-- SCRIPT SQL : 03_views.sql
-- ============================================================

-- ──────────────────────────────────────────────
-- VUE 1 : KPI GLOBAUX
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_global_kpis AS
SELECT
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS profit_margin_pct,
    COUNT(DISTINCT order_id)                AS total_orders,
    COUNT(DISTINCT customer_id)             AS total_customers,
    COUNT(DISTINCT product_id)              AS total_products,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id)::NUMERIC, 2) AS avg_order_value
FROM public.sales;

-- ──────────────────────────────────────────────
-- VUE 2 : PERFORMANCE PAR RÉGION
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_sales_by_region AS
SELECT
    region,
    COUNT(DISTINCT order_id)                AS nb_orders,
    COUNT(DISTINCT customer_id)             AS nb_customers,
    ROUND(SUM(sales)::NUMERIC, 2)           AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS margin_pct,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id)::NUMERIC, 2) AS avg_order_value
FROM public.sales
GROUP BY region;

-- ──────────────────────────────────────────────
-- VUE 3 : PERFORMANCE PAR CATÉGORIE
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_sales_by_category AS
SELECT
    category,
    sub_category,
    COUNT(*)                                AS nb_transactions,
    ROUND(SUM(sales)::NUMERIC, 2)           AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS margin_pct,
    ROUND(AVG(discount)*100, 1)             AS avg_discount_pct
FROM public.sales
GROUP BY category, sub_category;

-- ──────────────────────────────────────────────
-- VUE 4 : TENDANCES MENSUELLES
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_monthly_trends AS
SELECT
    order_year,
    order_month,
    order_quarter,
    DATE_TRUNC('month', order_date)         AS month_date,
    COUNT(DISTINCT order_id)                AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS margin_pct
FROM public.sales
GROUP BY order_year, order_month, order_quarter, DATE_TRUNC('month', order_date);

-- ──────────────────────────────────────────────
-- VUE 5 : PERFORMANCE PAR SEGMENT
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_sales_by_segment AS
SELECT
    segment,
    COUNT(DISTINCT customer_id)             AS nb_customers,
    COUNT(DISTINCT order_id)                AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS margin_pct
FROM public.sales
GROUP BY segment;

-- ──────────────────────────────────────────────
-- VUE 6 : PERFORMANCE PAR ÉTAT
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_sales_by_state AS
SELECT
    state,
    region,
    COUNT(DISTINCT order_id)                AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS revenue,
    ROUND(SUM(profit)::NUMERIC, 2)          AS profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2)    AS margin_pct
FROM public.sales
GROUP BY state, region
ORDER BY revenue DESC;


-- ──────────────────────────────────────────────
-- VUE 8 : TOP CLIENTS
-- ──────────────────────────────────────────────
CREATE OR REPLACE VIEW public.v_top_customers AS
SELECT
    customer_id,
    customer_name,
    segment,
    COUNT(DISTINCT order_id)                AS nb_orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS lifetime_value,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(sales)::NUMERIC, 2)           AS avg_order_value,
    MIN(order_date)                         AS first_order,
    MAX(order_date)                         AS last_order
FROM public.sales
GROUP BY customer_id, customer_name, segment
ORDER BY lifetime_value DESC;

-- Vérification
SELECT 'Vues créées avec succès :' AS message;
SELECT table_name FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;
