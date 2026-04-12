--  1) Channel Performance (Baseline)
-- SELECT 
-- 	channel,
--     COUNT(*) AS sessions,
--     SUM(converted) AS conversions,
--     ROUND(AVG(converted)*100,2) AS conv_rate_pct,
--     ROUND(SUM(order_value),2) as revenue,
--     ROUND(SUM(session_cost),2) as spend,
--     ROUND(SUM(order_value) / NULLIF(SUM(session_cost), 0), 2) as roi
-- FROM marketing_data
-- GROUP BY channel
-- ORDER BY roi DESC;

-- 2) Monthly Trend
-- SELECT
--     DATE_FORMAT(date, '%Y-%m') AS month,
--     channel,
--     SUM(converted) AS conversions,
--     ROUND(SUM(order_value), 2) AS revenue,
--     ROUND(SUM(session_cost), 2) AS spend
-- FROM marketing_data
-- GROUP BY month, channel
-- ORDER BY month, channel;

-- 3) ROI Tier (Segmentation)
-- SELECT
--     channel,
--     ROUND(SUM(order_value), 2) AS revenue,
--     ROUND(SUM(session_cost), 2) AS spend,

--     COALESCE(
--         ROUND(
--             (SUM(order_value) - SUM(session_cost)) 
--             / NULLIF(SUM(session_cost), 0) * 100
--         , 1),
--     0) AS roi_percentage,

--     CASE
--         WHEN SUM(session_cost) = 0 THEN 'No Cost'
--         WHEN SUM(order_value) / SUM(session_cost) > 5 THEN 'High'
--         WHEN SUM(order_value) / SUM(session_cost) > 1 THEN 'Medium'
--         ELSE 'Low'
--     END AS roi_tier

-- FROM marketing_data
-- GROUP BY channel
-- ORDER BY roi_percentage DESC;

-- 4) Attribution
SELECT
    lt.channel,

    ROUND(lt.last_touch_revenue, 2) AS last_touch_revenue,
    ROUND(li.linear_revenue, 2) AS linear_revenue,

    COALESCE(
        ROUND(
            (lt.last_touch_revenue - li.linear_revenue)
            / NULLIF(li.linear_revenue, 0) * 100
        , 1),
    0) AS delta_percentage

FROM
(
    -- Last-touch attribution
    SELECT
        channel,
        SUM(order_value) AS last_touch_revenue
    FROM marketing_data
    WHERE converted = 1
    GROUP BY channel
) lt

JOIN
(
    -- Linear attribution (fixed for ONLY_FULL_GROUP_BY)
    SELECT
        m.channel,
        COUNT(*) * 1.0 / t.total_sessions * t.total_revenue AS linear_revenue
    FROM marketing_data m
    CROSS JOIN (
        SELECT 
            COUNT(*) AS total_sessions,
            SUM(order_value) AS total_revenue
        FROM marketing_data
    ) t
    GROUP BY m.channel, t.total_sessions, t.total_revenue
) li

ON lt.channel = li.channel

ORDER BY delta_percentage DESC;

-- QUERY 5 — New vs Returning
-- SELECT
--     channel,
--     user_type,
--     SUM(converted) AS conversions,
--     ROUND(SUM(order_value), 2) AS revenue,
--     ROUND(AVG(order_value), 2) AS avg_order_value
-- FROM marketing_data
-- WHERE converted = 1
-- GROUP BY channel, user_type
-- ORDER BY channel, user_type;

-- QUERY 6 — Budget Simulation
-- WITH base AS (
--     SELECT
--         channel,
--         SUM(session_cost) AS spend,
--         AVG(converted) AS conv_rate,
--         SUM(order_value) / NULLIF(SUM(converted), 0) AS aov
--     FROM marketing_data
--     GROUP BY channel
-- ),
-- sim AS (
--     SELECT *,
--         CASE
--             WHEN channel = 'Social Media' THEN spend * 0.5
--             WHEN channel = 'Email' THEN spend * 1.6
--             WHEN channel = 'Referral' THEN spend * 1.5
--             ELSE spend
--         END AS new_spend
--     FROM base
-- )
-- SELECT
--     channel,
--     ROUND(spend, 2) AS current_spend,
--     ROUND(new_spend, 2) AS simulated_spend,
--     ROUND(spend * conv_rate * aov, 2) AS current_revenue,
--     ROUND(new_spend * conv_rate * aov, 2) AS simulated_revenue,
--     ROUND((new_spend - spend) * conv_rate * aov, 2) AS delta
-- FROM sim
-- ORDER BY delta DESC;
