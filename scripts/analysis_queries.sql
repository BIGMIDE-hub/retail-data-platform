
-- ONLINE RETAIL DATA PLATFORM
-- Required SQL Business Analysis

-- 1. MONTHLY REVENUE AND PREVIOUS MONTH COMPARISON
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date)::date AS sales_month,
        SUM(total_amount) AS revenue
    FROM staging.orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    sales_month,
    revenue,
    LAG(revenue) OVER (ORDER BY sales_month) AS previous_month_revenue,
    revenue - LAG(revenue) OVER (ORDER BY sales_month) AS revenue_change
FROM monthly_revenue
ORDER BY sales_month;


-- 2. TOP FIVE PRODUCTS BY REVENUE WITHIN EACH CATEGORY
WITH product_revenue AS (
    SELECT
        c.category_name,
        p.product_name,
        SUM(
            oi.quantity * oi.unit_price *
            (1 - COALESCE(oi.discount_pct, 0) / 100)
        ) AS revenue
    FROM staging.order_items oi
    JOIN staging.products p
        ON oi.product_id = p.product_id
    JOIN staging.categories c
        ON p.category_id = c.category_id
    GROUP BY c.category_name, p.product_name
),
ranked_products AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY category_name
            ORDER BY revenue DESC
        ) AS product_rank
    FROM product_revenue
)
SELECT *
FROM ranked_products
WHERE product_rank <= 5
ORDER BY category_name, product_rank;


-- 3. CUSTOMER LIFETIME VALUE AND CUSTOMER TIERS
WITH customer_value AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        COALESCE(SUM(o.total_amount), 0) AS lifetime_value
    FROM staging.customers c
    LEFT JOIN staging.orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
),
tiered_customers AS (
    SELECT
        *,
        NTILE(3) OVER (ORDER BY lifetime_value DESC) AS tier_number
    FROM customer_value
)
SELECT
    customer_id,
    first_name,
    last_name,
    lifetime_value,
    CASE
        WHEN tier_number = 1 THEN 'Gold'
        WHEN tier_number = 2 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM tiered_customers
ORDER BY lifetime_value DESC;


-- 4. PAYMENT SUCCESS RATE BY PAYMENT METHOD
SELECT
    payment_method,
    COUNT(*) AS total_payments,
    COUNT(*) FILTER (
        WHERE LOWER(payment_status) IN
        ('success', 'successful', 'paid', 'completed')
    ) AS successful_payments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE LOWER(payment_status) IN
            ('success', 'successful', 'paid', 'completed')
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS success_rate_percentage
FROM staging.payments
GROUP BY payment_method
ORDER BY success_rate_percentage DESC;


-- 5. NEW VS RETURNING CUSTOMERS EACH MONTH
WITH customer_months AS (
    SELECT DISTINCT
        customer_id,
        DATE_TRUNC('month', order_date)::date AS order_month
    FROM staging.orders
),
first_purchase AS (
    SELECT
        customer_id,
        MIN(order_month) AS first_order_month
    FROM customer_months
    GROUP BY customer_id
)
SELECT
    cm.order_month,
    COUNT(DISTINCT CASE
        WHEN cm.order_month = fp.first_order_month
        THEN cm.customer_id
    END) AS new_customers,
    COUNT(DISTINCT CASE
        WHEN cm.order_month > fp.first_order_month
        THEN cm.customer_id
    END) AS returning_customers
FROM customer_months cm
JOIN first_purchase fp
    ON cm.customer_id = fp.customer_id
GROUP BY cm.order_month
ORDER BY cm.order_month;
