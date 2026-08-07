-- ===========================================================
-- Project: GA4 Ecommerce Analytics
-- File: 06_analytics_tables.sql
-- Purpose: Create analytical tables for Power BI
-- ===========================================================


-- ===========================================================
-- 1. Monthly revenue
-- ===========================================================


CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.revenue_monthly`
AS


SELECT

    FORMAT_DATE(
        '%Y-%m',
        PARSE_DATE('%Y%m%d', event_date)
    ) AS month,


    COUNT(DISTINCT ecommerce.transaction_id)
        AS transactions,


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
    month


ORDER BY
    month;



-- ===========================================================
-- 2. Revenue by country
-- ===========================================================

-- Business purpose:
-- Create country-level revenue table for geographic analysis.


CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.revenue_by_country`
AS


SELECT

    geo.country,

    COUNT(DISTINCT ecommerce.transaction_id)
        AS transactions,


    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,


    ROUND(
        SUM(ecommerce.purchase_revenue)
        /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value


FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`


WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND ecommerce.purchase_revenue IS NOT NULL


GROUP BY
    geo.country


ORDER BY
    revenue DESC;


-- ===========================================================
-- 3. Channel performance
-- ===========================================================

-- Business purpose:
-- Create traffic source performance table for marketing analysis.


CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.channel_performance`
AS


SELECT

    traffic_source.source,

    traffic_source.medium,


    COUNT(DISTINCT ecommerce.transaction_id)
        AS transactions,


    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS revenue,


    ROUND(
        SUM(ecommerce.purchase_revenue)
        /
        COUNT(DISTINCT ecommerce.transaction_id),
        2
    ) AS average_order_value


FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`


WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND ecommerce.purchase_revenue IS NOT NULL


GROUP BY
    traffic_source.source,
    traffic_source.medium


ORDER BY
    revenue DESC;


-- ===========================================================
-- 4. Product performance
-- ===========================================================

-- Business purpose:
-- Create product-level performance table for ecommerce analysis.


CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.product_performance`
AS


SELECT

    item.item_name,


    COUNT(DISTINCT ecommerce.transaction_id)
        AS transactions,


    SUM(item.quantity)
        AS items_sold,


    ROUND(
        SUM(item.quantity * item.price),
        2
    ) AS revenue


FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,


UNNEST(items) AS item


WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL


GROUP BY
    item.item_name


ORDER BY
    revenue DESC;


-- ===========================================================
-- 5. Customer metrics
-- ===========================================================

-- Business purpose:
-- Create customer-level table for retention and customer value analysis.


CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.customer_metrics`
AS


WITH customer_orders AS (

SELECT

    user_pseudo_id,


    COUNT(DISTINCT ecommerce.transaction_id)
        AS orders,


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

)


SELECT

    user_pseudo_id,

    orders,

    revenue,


    CASE
        WHEN orders = 1 THEN 'One-time customer'
        WHEN orders > 1 THEN 'Returning customer'
    END AS customer_type


FROM customer_orders;


-- ===========================================================
-- 6. Funnel metrics
-- ===========================================================

-- Business purpose:
-- Create ecommerce funnel table for user journey analysis.


-- ===========================================================
-- 6. Funnel metrics
-- ===========================================================

CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.funnel_metrics`
AS


SELECT

    event_name,

    COUNT(DISTINCT user_pseudo_id) AS users,


    CASE
        WHEN event_name = 'view_item' THEN 1
        WHEN event_name = 'add_to_cart' THEN 2
        WHEN event_name = 'begin_checkout' THEN 3
        WHEN event_name = 'purchase' THEN 4
    END AS funnel_step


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
    funnel_step;


-- ===========================================================
-- 7. Product conversion analysis
-- ===========================================================

CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.product_conversion`
AS

WITH product_events AS (

SELECT

    items.item_name,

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
UNNEST(items) AS items


WHERE event_name IN (
    'view_item',
    'add_to_cart',
    'purchase'
)


GROUP BY
    item_name

)


SELECT

    item_name,
    viewed_users,
    cart_users,
    purchased_users,

    ROUND(
    SAFE_DIVIDE(cart_users, viewed_users),
    4
    ) AS view_to_cart_rate,

    ROUND(
    SAFE_DIVIDE(purchased_users, viewed_users),
    4
    ) AS view_to_purchase_rate


FROM product_events;


-- ===========================================================
-- Marketing channels
-- ===========================================================

CREATE OR REPLACE TABLE
`ga4-ecommerce-analysis-504613.ga4_ecommerce_analysis.marketing_channels`
AS

SELECT

CASE

    WHEN source = '(direct)'
        THEN 'Direct'

    WHEN medium = 'organic'
        THEN 'Organic Search'

    WHEN medium = 'cpc'
        THEN 'Paid Search'

    WHEN medium = 'referral'
        THEN 'Referral'

    ELSE 'Other'

END AS marketing_channel,

COUNT(DISTINCT ecommerce.transaction_id) AS transactions,

SUM(ecommerce.purchase_revenue) AS revenue,

ROUND(
    SAFE_DIVIDE(
        SUM(ecommerce.purchase_revenue),
        COUNT(DISTINCT ecommerce.transaction_id)
    ),
2) AS average_order_value

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
event_name='purchase'

GROUP BY
marketing_channel

ORDER BY
revenue DESC;