-- =============================================================================
-- WITLE ACADEMY CAPSTONE PROJECT: SIZWE COFFEE (PTY) LTD
-- SCRIPT FILE: 02_analysis.sql
-- DESCRIPTION: Phase 1 to Phase 4 SQL Diagnostic & Scenario Queries
-- STUDENT: Keketso Ashley Baboile
-- TARGET ENGINE: Databricks SQL / Apache Spark SQL
-- =============================================================================

-- -----------------------------------------------------------------------------
-- PHASE 1: REVENUE CONTROL TOTAL RECONCILIATION
-- Target Benchmark: FY2025 Total Revenue = R480 000 023,35
-- -----------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT o.order_id)           AS total_orders,
    SUM(l.units)                          AS total_units_sold,
    ROUND(SUM(l.line_revenue), 2)        AS fy25_total_revenue
FROM workspace.default.sizwe_sales_orders o
JOIN workspace.default.sizwe_sales_lines l 
    ON o.order_id = l.order_id
WHERE o.order_date >= '2024-07-01' 
  AND o.order_date <= '2025-06-30';


-- -----------------------------------------------------------------------------
-- PHASE 2.1: YOY CHANNEL MARGIN VARIANCE ANALYSIS
-- Evaluates Revenue, COGS, and Gross Margin % by Channel (FY24 vs FY25)
-- -----------------------------------------------------------------------------
SELECT 
    o.channel,
    -- FY2024 Performance
    ROUND(SUM(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.line_revenue ELSE 0 END), 2) AS fy24_revenue,
    ROUND(SUM(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.line_cogs ELSE 0 END), 2)    AS fy24_cogs,
    ROUND((SUM(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.line_revenue - l.line_cogs ELSE 0 END) / 
           NULLIF(SUM(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.line_revenue ELSE 0 END), 0)) * 100, 2) AS fy24_gross_margin_pct,
    
    -- FY2025 Performance
    ROUND(SUM(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.line_revenue ELSE 0 END), 2) AS fy25_revenue,
    ROUND(SUM(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.line_cogs ELSE 0 END), 2)    AS fy25_cogs,
    ROUND((SUM(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.line_revenue - l.line_cogs ELSE 0 END) / 
           NULLIF(SUM(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.line_revenue ELSE 0 END), 0)) * 100, 2) AS fy25_gross_margin_pct
FROM workspace.default.sizwe_sales_orders o
JOIN workspace.default.sizwe_sales_lines l 
    ON o.order_id = l.order_id
GROUP BY o.channel;


-- -----------------------------------------------------------------------------
-- PHASE 2.2: SKU-LEVEL DISCOUNTING & COGS INFLATION DIAGNOSIS
-- Tests management hypothesis of sales rep price degradation vs unit COGS inflation
-- -----------------------------------------------------------------------------
SELECT 
    l.sku,
    ROUND(AVG(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.discount_rate ELSE NULL END) * 100, 2) AS fy24_avg_discount_pct,
    ROUND(AVG(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.discount_rate ELSE NULL END) * 100, 2) AS fy25_avg_discount_pct,
    ROUND(AVG(CASE WHEN o.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN l.unit_cogs ELSE NULL END), 2)           AS fy24_avg_unit_cogs,
    ROUND(AVG(CASE WHEN o.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN l.unit_cogs ELSE NULL END), 2)           AS fy25_avg_unit_cogs
FROM workspace.default.sizwe_sales_orders o
JOIN workspace.default.sizwe_sales_lines l 
    ON o.order_id = l.order_id
GROUP BY l.sku
ORDER BY l.sku;


-- -----------------------------------------------------------------------------
-- PHASE 3.1: ACCOUNTS RECEIVABLE & DSO CALCULATION
-- Quantifies cash collection rate and year-end locked receivables
-- -----------------------------------------------------------------------------
SELECT 
    ROUND(SUM(invoice_amount), 2)                                 AS total_invoiced_fy25,
    ROUND(SUM(amount_collected), 2)                               AS total_collected_fy25,
    ROUND(SUM(open_balance), 2)                                   AS total_open_ar_fy25,
    ROUND((SUM(amount_collected) / SUM(invoice_amount)) * 100, 2) AS collection_rate_pct,
    ROUND((SUM(open_balance) / SUM(invoice_amount)) * 365, 1)     AS dso_days
FROM workspace.default.sizwe_ar_ledger;


-- -----------------------------------------------------------------------------
-- PHASE 3.2: BELOW-COGS COMMERCIAL OVERHEAD & NET MARGIN BY CHANNEL
-- Incorporates supermarket listing fees and trade promotion spend
-- -----------------------------------------------------------------------------
WITH channel_sales AS (
    SELECT 
        o.channel,
        SUM(l.line_revenue) AS gross_revenue,
        SUM(l.line_revenue - l.line_cogs) AS gross_profit
    FROM workspace.default.sizwe_sales_orders o
    JOIN workspace.default.sizwe_sales_lines l ON o.order_id = l.order_id
    WHERE o.order_date BETWEEN '2024-07-01' AND '2025-06-30'
    GROUP BY o.channel
),
commercial_expenses AS (
    SELECT 
        c.channel,
        COALESCE(SUM(lf.fee_amount), 0) AS total_listing_fees,
        COALESCE(SUM(tp.promo_amount), 0) AS total_trade_promos
    FROM workspace.default.sizwe_customers c
    LEFT JOIN workspace.default.sizwe_listing_fees lf ON c.customer_id = lf.customer_id
    LEFT JOIN workspace.default.sizwe_trade_promotions tp ON c.customer_id = tp.customer_id
    GROUP BY c.channel
)
SELECT 
    cs.channel,
    ROUND(cs.gross_revenue, 2)                                                 AS gross_revenue,
    ROUND(cs.gross_profit, 2)                                                  AS gross_profit,
    ROUND(ce.total_listing_fees, 2)                                            AS listing_fees,
    ROUND(ce.total_trade_promos, 2)                                            AS trade_promos,
    ROUND(cs.gross_profit - (ce.total_listing_fees + ce.total_trade_promos), 2) AS net_commercial_profit,
    ROUND(((cs.gross_profit - (ce.total_listing_fees + ce.total_trade_promos)) / cs.gross_revenue) * 100, 2) AS net_commercial_margin_pct
FROM channel_sales cs
JOIN commercial_expenses ce ON cs.channel = ce.channel;


-- -----------------------------------------------------------------------------
-- PHASE 4: R5 MILLION STRATEGIC CAPITAL ALLOCATION SCENARIO MODEL
-- Evaluates Subscription Expansion vs Wholesale Expansion ROI and payback
-- -----------------------------------------------------------------------------
SELECT 
    'Subscription Expansion'                                                     AS scenario,
    5000000.00                                                                   AS capital_investment,
    3.5                                                                          AS revenue_multiplier,
    ROUND(5000000.00 * 3.5, 2)                                                   AS projected_incremental_revenue,
    0.3296                                                                       AS net_commercial_margin_pct,
    ROUND((5000000.00 * 3.5) * 0.3296, 2)                                        AS projected_incremental_net_profit,
    ROUND(5000000.00 / ((5000000.00 * 3.5) * 0.3296), 2)                         AS payback_period_years
UNION ALL
SELECT 
    'Wholesale Expansion'                                                        AS scenario,
    5000000.00                                                                   AS capital_investment,
    2.8                                                                          AS revenue_multiplier,
    ROUND(5000000.00 * 2.8, 2)                                                   AS projected_incremental_revenue,
    0.2916                                                                       AS net_commercial_margin_pct,
    ROUND((5000000.00 * 2.8) * 0.2916, 2)                                        AS projected_incremental_net_profit,
    ROUND(5000000.00 / ((5000000.00 * 2.8) * 0.2916), 2)                         AS payback_period_years;
