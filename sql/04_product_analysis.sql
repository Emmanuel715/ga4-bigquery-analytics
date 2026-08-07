-- ===========================================================
-- Project: GA4 Ecommerce Analytics
-- File: 04_product_analysis.sql
-- Purpose: Analyze product performance
-- ===========================================================

-- ===========================================================
-- 1. Top products by revenue
-- ===========================================================

-- Business question:
-- Which products generate the highest revenue?


SELECT
    item.item_name,

    COUNT(DISTINCT ecommerce.transaction_id) AS transactions,

    SUM(item.quantity) AS items_sold,

    ROUND(
        SUM(item.price * item.quantity),
        2
    ) AS revenue


FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS item


WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND item.price IS NOT NULL
    AND item.quantity IS NOT NULL


GROUP BY
    item.item_name

ORDER BY
    revenue DESC

LIMIT 10;

-- Findings:
-- • Apparel products generate the majority of ecommerce revenue.
-- • Google Zip Hoodie F/C is the top revenue-generating product.
-- • Products with the highest sales volume are not always the highest revenue products.
-- • Product performance should be evaluated using both quantity sold and generated revenue.
-- • Revenue analysis highlights higher-value products that may require different marketing strategies.


-- ===========================================================
-- 2. Product views vs purchases
-- ===========================================================

-- Business question:
-- Which products attract users but fail to convert into purchases?


WITH product_events AS (

SELECT
    item.item_name,

    event_name,

    COUNT(DISTINCT user_pseudo_id) AS users

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS item

WHERE
    event_name IN (
        'view_item',
        'add_to_cart',
        'purchase'
    )

GROUP BY
    item.item_name,
    event_name

)


SELECT
    item_name,

    SUM(
        CASE WHEN event_name = 'view_item'
        THEN users ELSE 0 END
    ) AS viewed_users,

    SUM(
        CASE WHEN event_name = 'add_to_cart'
        THEN users ELSE 0 END
    ) AS cart_users,

    SUM(
        CASE WHEN event_name = 'purchase'
        THEN users ELSE 0 END
    ) AS purchased_users


FROM product_events

GROUP BY
    item_name

ORDER BY
    viewed_users DESC

LIMIT 20;

-- Findings:
-- • Product popularity varies significantly between views and purchases.
-- • Some products receive high user interest but generate relatively few purchases.
-- • Products such as Google Campus Bike Eco Tee Navy show potential conversion issues
--   despite strong engagement.
-- • Products with high purchase volume should be analyzed separately from products
--   with high visibility.
-- • Product views alone are not sufficient to evaluate product performance.


-- ===========================================================
-- 3. Product conversion rate
-- ===========================================================

-- Business question:
-- Which products convert views into purchases most effectively?


WITH product_events AS (

SELECT
    item.item_name,

    COUNT(DISTINCT CASE
        WHEN event_name = 'view_item'
        THEN user_pseudo_id
    END) AS viewed_users,

    COUNT(DISTINCT CASE
        WHEN event_name = 'add_to_cart'
        THEN user_pseudo_id
    END) AS cart_users,

    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase'
        THEN user_pseudo_id
    END) AS purchased_users


FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS item

WHERE
    event_name IN (
        'view_item',
        'add_to_cart',
        'purchase'
    )

GROUP BY
    item.item_name

)


SELECT
    item_name,

    viewed_users,
    cart_users,
    purchased_users,

    ROUND(
        cart_users / viewed_users * 100,
        2
    ) AS view_to_cart_rate,

    ROUND(
        purchased_users / viewed_users * 100,
        2
    ) AS view_to_purchase_rate


FROM product_events

WHERE viewed_users > 100

ORDER BY
    view_to_purchase_rate DESC

LIMIT 20;

-- Findings:
-- • Products with the highest conversion rates are not necessarily the products
--   generating the most revenue.
-- • Smaller accessory products demonstrate very high view-to-purchase conversion rates.
-- • Revenue leaders and conversion leaders represent different product groups.
-- • Conversion analysis should be combined with revenue analysis when making
--   product decisions.
-- • Minimum view thresholds are required to avoid misleading conversion rates
--   from low-volume products.


-- ===========================================================
-- 4. Products with high interest but low conversion
-- ===========================================================

-- Business question:
-- Which products attract users but fail to convert into purchases?


WITH product_performance AS (

SELECT
    item.item_name,

    COUNT(DISTINCT CASE
        WHEN event_name = 'view_item'
        THEN user_pseudo_id
    END) AS viewed_users,

    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase'
        THEN user_pseudo_id
    END) AS purchased_users


FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS item

WHERE
    event_name IN (
        'view_item',
        'purchase'
    )

GROUP BY
    item.item_name

)


SELECT
    item_name,
    viewed_users,
    purchased_users,

    ROUND(
        purchased_users / viewed_users * 100,
        2
    ) AS purchase_rate


FROM product_performance

WHERE
    viewed_users >= 500

ORDER BY
    purchase_rate ASC

LIMIT 20;

-- Findings:
-- • Several products receive thousands of views but have no recorded purchases.
-- • Products with high visibility and zero conversion represent potential optimization
--   opportunities.
-- • These products should be investigated further to identify possible issues with
--   availability, pricing, product pages, or tracking.
-- • Conversion analysis helps identify products that require attention beyond
--   revenue-based ranking.