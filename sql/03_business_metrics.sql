-- ===========================================================
-- Project: GA4 Ecommerce Analytics
-- File: 03_business_metrics.sql
-- Purpose: Calculate business KPIs and ecommerce metrics
-- ===========================================================

-- ===========================================================
-- 1. Revenue Overview
-- ===========================================================

-- Business question:
-- What is the total revenue generated during the analyzed period?

SELECT
    COUNT(*) AS purchase_events,
    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS total_revenue,
    ROUND(
        SUM(ecommerce.purchase_revenue) /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.purchase_revenue IS NOT NULL
    AND ecommerce.transaction_id IS NOT NULL;

-- Findings:
-- • The dataset contains 4,452 valid transactions with available revenue and transaction IDs.
-- • Total revenue generated during the analyzed period is 360,837.
-- • The average order value is approximately 81.05 per transaction.
-- • Revenue calculations exclude purchase events with missing revenue or transaction IDs.


-- ===========================================================
-- 2. Revenue over time
-- ===========================================================

-- Business question:
-- How does revenue change over time?

SELECT
    FORMAT_DATE('%Y-%m', PARSE_DATE('%Y%m%d', event_date)) AS month,
    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.purchase_revenue IS NOT NULL
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    month

ORDER BY
    month;

-- Findings:
-- • December generated the highest number of transactions and the highest revenue.
-- • Revenue increased from November to December, mainly driven by higher transaction volume.
-- • January showed a significant decrease in revenue compared to December.
-- • The January decline should be interpreted carefully due to the limited analysis period.


-- ===========================================================
-- 3. Revenue by country
-- ===========================================================

-- Business question:
-- Which countries generate the most revenue?

SELECT
    geo.country,
    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS revenue,
    ROUND(
        SUM(ecommerce.purchase_revenue) /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.purchase_revenue IS NOT NULL
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    geo.country

ORDER BY
    revenue DESC

LIMIT 10;

-- Findings:
-- • The United States is the largest revenue-generating market, 
--   matching its position as the largest user segment.
-- • India and Canada demonstrate strong commercial performance,
--   generating significant revenue beyond their user volume.
-- • Average order value is relatively consistent across top countries.
-- • Revenue concentration should be considered when prioritizing market strategies.
-- • User volume alone does not fully represent business value, therefore
--   revenue and transaction metrics provide additional context.


-- ===========================================================
-- 4. Revenue by traffic source
-- ===========================================================

-- Business question:
-- Which traffic sources generate the most revenue?

SELECT
    traffic_source.source,
    traffic_source.medium,

    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,

    ROUND(
        SUM(ecommerce.purchase_revenue) /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.purchase_revenue IS NOT NULL
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    traffic_source.source,
    traffic_source.medium

ORDER BY
    revenue DESC

LIMIT 10;

-- Findings:
-- • Google organic is the top revenue-generating channel, confirming its importance
--   as a key acquisition source.
-- • Direct traffic is the second largest contributor to revenue, suggesting strong
--   value from users who already know the brand.
-- • Referral traffic also contributes significantly to ecommerce revenue.
-- • Google paid search (cpc) generates fewer transactions and lower average order value
--   compared with organic search.
-- • Traffic channels should be evaluated further using conversion metrics and marketing costs.


-- ===========================================================
-- 5. Conversion Funnel
-- ===========================================================

-- Business question:
-- How many users move through each stage of the ecommerce funnel?


SELECT
    event_name,
    COUNT(DISTINCT user_pseudo_id) AS users

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name IN (
        'view_item',
        'add_to_cart',
        'begin_checkout',
        'purchase'
    )

GROUP BY
    event_name

ORDER BY
    users DESC;

-- Findings:
-- • The largest drop-off occurs between product views and adding items to cart.
-- • Most users who add products to cart continue to the checkout stage.
-- • The checkout-to-purchase conversion rate shows a significant loss of users.
-- • Further analysis should investigate checkout abandonment and possible friction points.

-- ===========================================================
-- 6. User-level Conversion Funnel
-- ===========================================================

-- Business question:
-- What percentage of users move through each funnel stage?


WITH user_funnel AS (

SELECT
    user_pseudo_id,

    MAX(CASE WHEN event_name = 'view_item' THEN 1 ELSE 0 END) AS viewed_product,

    MAX(CASE WHEN event_name = 'add_to_cart' THEN 1 ELSE 0 END) AS added_to_cart,

    MAX(CASE WHEN event_name = 'begin_checkout' THEN 1 ELSE 0 END) AS started_checkout,

    MAX(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS purchased

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    user_pseudo_id

)

SELECT
    COUNT(*) AS total_users,

    SUM(viewed_product) AS users_viewed_product,

    SUM(added_to_cart) AS users_added_to_cart,

    SUM(started_checkout) AS users_started_checkout,

    SUM(purchased) AS users_purchased

FROM user_funnel;

-- Findings:
-- • Around 23% of users reached the product view stage.
-- • The largest drop-off occurs before adding products to the cart.
-- • Most users who add products to the cart continue to checkout.
-- • Checkout completion rate is approximately 45%, indicating potential friction
--   during the final purchase stage.
-- • Further analysis should investigate checkout abandonment factors.


-- ===========================================================
-- 7. Revenue by device category
-- ===========================================================

-- Business question:
-- Which devices generate the most ecommerce revenue?


SELECT
    device.category,

    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,

    ROUND(
        SUM(ecommerce.purchase_revenue) /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'
    AND ecommerce.purchase_revenue IS NOT NULL
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    device.category

ORDER BY
    revenue DESC;

-- Findings:
-- • Desktop generates the highest revenue and transaction volume.
-- • Mobile users represent a significant share of ecommerce revenue,
--   contributing nearly as much as desktop users.
-- • Average order value is similar across device categories.
-- • Mobile performance should not be overlooked because mobile users
--   contribute substantial business value.