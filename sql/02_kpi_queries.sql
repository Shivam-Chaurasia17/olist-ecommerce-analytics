
-- OLIST E-COMMERCE ANALYTICS: CORE KPI & BUSINESS INTELLIGENCE QUERIES
-- Database: SQLite (data/processed/olist.db)

###############################-----------------------#################

--  Month-over-Month (MoM) Revenue Growth
-- Techniques: CTE, Aggregation, LAG() Window Function, NULLIF

WITH monthly_revenue AS (
    SELECT 
        strftime('%Y-%m', o.order_purchase_timestamp) AS order_month,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS total_gmv
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT 
    order_month,
    total_orders,
    total_gmv,
    LAG(total_gmv) OVER (ORDER BY order_month) AS prev_month_gmv,
    ROUND(
        (total_gmv - LAG(total_gmv) OVER (ORDER BY order_month)) * 100.0 / 
        NULLIF(LAG(total_gmv) OVER (ORDER BY order_month), 0), 
        2
    ) AS mom_growth_pct
FROM monthly_revenue
ORDER BY order_month;


###########################---------------------------####################
-- 2. Pareto (80/20) Product Category Analysis
-- Techniques: CTE, Multi-Table Join, Running Total Window Function

WITH category_sales AS (
    SELECT 
        p.product_category_name_english AS category,
        COUNT(oi.order_item_id) AS units_sold,
        ROUND(SUM(oi.price), 2) AS category_revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT 
    category,
    units_sold,
    category_revenue,
    ROUND(
        SUM(category_revenue) OVER (ORDER BY category_revenue DESC) * 100.0 / 
        SUM(category_revenue) OVER (), 
        2
    ) AS cumulative_revenue_pct
FROM category_sales
ORDER BY category_revenue DESC
LIMIT 15;


############################-------------------------#####################
-- 3. Top 3 Sellers per State by Revenue
-- Techniques: Complex Joins (INNER + LEFT), Subquery, DENSE_RANK()

SELECT *
FROM (
    SELECT 
        s.seller_state,
        s.seller_id,
        COUNT(DISTINCT oi.order_id) AS orders_fulfilled,
        ROUND(SUM(oi.price), 2) AS seller_revenue,
        ROUND(AVG(r.review_score), 2) AS avg_review_score,
        DENSE_RANK() OVER (
            PARTITION BY s.seller_state 
            ORDER BY SUM(oi.price) DESC
        ) AS state_rank
    FROM sellers s
    JOIN order_items oi ON s.seller_id = oi.seller_id
    JOIN orders o ON oi.order_id = o.order_id
    LEFT JOIN order_reviews r ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_state, s.seller_id
) ranked_sellers
WHERE state_rank <= 3
ORDER BY seller_state, state_rank;