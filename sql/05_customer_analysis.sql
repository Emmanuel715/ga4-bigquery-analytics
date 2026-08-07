-- ===========================================================
-- Project: GA4 Ecommerce Analytics
-- File: 05_customer_analysis.sql
-- Purpose: Analyze customer behavior and purchasing patterns
-- ===========================================================

-- ===========================================================
-- 1. One-time vs returning customers
-- ===========================================================

-- Business question:
-- How many customers made one purchase versus multiple purchases?


WITH customer_orders AS (

SELECT
    user_pseudo_id,

    COUNT(DISTINCT ecommerce.transaction_id) AS orders

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    user_pseudo_id

)


SELECT

    CASE
        WHEN orders = 1 THEN 'One-time customer'
        WHEN orders > 1 THEN 'Returning customer'
    END AS customer_type,

    COUNT(*) AS customers

FROM customer_orders

GROUP BY customer_type

ORDER BY customers DESC;

-- Findings:
-- • Most customers made only one purchase during the analyzed period.
-- • Returning customers represent a smaller share of the customer base.
-- • Customer retention should be interpreted carefully because the dataset covers
--   only approximately three months.
-- • Further analysis should compare revenue contribution between one-time and
--   returning customers.


-- ===========================================================
-- 2. Revenue by customer type
-- ===========================================================

-- Business question:
-- Do returning customers generate more revenue than one-time customers?


WITH customer_orders AS (

SELECT
    user_pseudo_id,

    COUNT(DISTINCT ecommerce.transaction_id) AS orders,

    SUM(ecommerce.purchase_revenue) AS revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND ecommerce.purchase_revenue IS NOT NULL

GROUP BY
    user_pseudo_id

)


SELECT

    CASE
        WHEN orders = 1 THEN 'One-time customer'
        WHEN orders > 1 THEN 'Returning customer'
    END AS customer_type,


    COUNT(*) AS customers,

    ROUND(SUM(revenue),2) AS revenue,

    ROUND(
        AVG(revenue),
        2
    ) AS average_customer_value


FROM customer_orders

GROUP BY customer_type

ORDER BY revenue DESC;

-- Findings:
-- • One-time customers represent the majority of the customer base and generate
--   the largest share of total revenue.
-- • Returning customers are a smaller segment but have a significantly higher
--   average customer value.
-- • Increasing customer retention may create additional revenue opportunities.
-- • Retention insights should be interpreted carefully because the dataset covers
--   only approximately three months.


-- ===========================================================
-- 3. Customer purchase frequency
-- ===========================================================

-- Business question:
-- How many orders do customers typically make?


WITH customer_orders AS (

SELECT
    user_pseudo_id,

    COUNT(DISTINCT ecommerce.transaction_id) AS orders

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    user_pseudo_id

)


SELECT

    orders,

    COUNT(*) AS customers

FROM customer_orders

GROUP BY orders

ORDER BY orders;

-- Findings:
-- • The majority of customers made only one purchase during the analyzed period.
-- • The number of customers decreases significantly as purchase frequency increases.
-- • A small group of highly active customers generated multiple transactions.
-- • Customer retention represents a potential growth opportunity.
-- • Extremely frequent purchasers should be investigated separately to validate
--   whether they represent typical customer behavior.


-- ===========================================================
-- 4. Top customers by revenue
-- ===========================================================

-- Business question:
-- Which customers generate the highest revenue?


SELECT

    user_pseudo_id,

    COUNT(DISTINCT ecommerce.transaction_id) AS orders,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue


FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND ecommerce.purchase_revenue IS NOT NULL

GROUP BY
    user_pseudo_id

ORDER BY
    revenue DESC

LIMIT 10;

-- Findings:
-- • The highest-value customers are not always those with the highest purchase frequency.
-- • Some customers generate significant revenue through a small number of large orders.
-- • High-value customers represent potential targets for retention and loyalty strategies.
-- • User-level analysis is based on GA4 anonymous identifiers and should be interpreted
--   as behavioral analysis rather than identified customer analysis.


