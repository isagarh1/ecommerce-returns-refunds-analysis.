/*=============================================================================
  E-COMMERCE RETURNS & REFUNDS ANALYSIS — POSTGRESQL
  Approved analytical scope: SEVEN business questions

  Q1. Overall return performance.
  Q2. Monthly order-cohort return trends.
  Q3. Category- and subcategory-level return rates and estimated exposure.
  Q4. Product-level return risk and estimated refund exposure.
  Q5. Return performance by sales channel and customer segment.
  Q6. Return timing after delivery.
  Q7. Discount-band return behaviour and Pearson correlation.

  SCOPE EXCLUSION
  Return-reason analysis is excluded from the approved questions, SQL outputs,
  and Power BI report. The source field may remain in the cleaned dataset, but
  it is not used for analytical outputs in this project version.

  Use this PostgreSQL script as the current seven-question analysis version.
=============================================================================*/

-- Validate the cleaned data and return-status consistency.
SELECT
    COUNT(*) AS total_order_lines,
    COUNT(DISTINCT order_line_id) AS unique_order_lines,
    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(*) FILTER (
        WHERE return_flag = 'Y'
    ) AS returned_order_lines_by_flag,

    COUNT(*) FILTER (
        WHERE return_quantity > 0
    ) AS lines_with_returned_quantity,

    COUNT(*) FILTER (
        WHERE return_flag = 'Y'
          AND COALESCE(return_quantity, 0) = 0
    ) AS returned_flag_without_quantity,

    COUNT(*) FILTER (
        WHERE COALESCE(return_flag, '') <> 'Y'
          AND return_quantity > 0
    ) AS returned_quantity_without_flag,

    COUNT(*) FILTER (
        WHERE return_flag IS NULL
    ) AS missing_return_flag,

    COUNT(*) FILTER (
        WHERE return_quantity < 0
           OR return_quantity > quantity
    ) AS invalid_return_quantity
FROM vw_ecommerce_returns_clean;


-- What is the overall return performance of the business?
SELECT

    COUNT(DISTINCT order_id)AS total_orders,
    COUNT(DISTINCT order_id)
        FILTER (WHERE return_quantity > 0)
        AS returned_orders,

    ROUND(
        100.0 *
        COUNT(DISTINCT order_id)
            FILTER (WHERE return_quantity > 0)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS order_return_rate_pct,

    SUM(quantity)
        AS ordered_units,
    SUM(return_quantity)
        AS returned_units,

    ROUND(
        100.0 * SUM(return_quantity)
        / NULLIF(SUM(quantity), 0),
        2
    ) AS unit_return_rate_pct
FROM vw_ecommerce_returns_clean;


-- How are returns changing across monthly order cohorts?

-- ===========================================
-- QUESTION 2: MONTHLY RETURN TREND ANALYSIS
-- Database: PostgreSQL
-- Cohort: Order_Date
-- ===========================================

WITH monthly_metrics AS
(
    SELECT
        DATE_TRUNC('month', order_date)::DATE
            AS order_month,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT order_id)
            FILTER (WHERE return_quantity > 0)
            AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(COALESCE(return_quantity, 0))
            AS returned_units
    FROM vw_ecommerce_returns_clean
    WHERE order_date IS NOT NULL
    GROUP BY DATE_TRUNC('month', order_date)::DATE
),

monthly_rates AS
(
    SELECT
        order_month,
        total_orders,
        returned_orders,

        ROUND(
            100.0 * returned_orders /
            NULLIF(total_orders, 0),
            2
        ) AS order_return_rate_pct,

        ordered_units,
        returned_units,

        ROUND(
            100.0 * returned_units /
            NULLIF(ordered_units, 0),
            2
        ) AS unit_return_rate_pct
    FROM monthly_metrics
)
SELECT
    TO_CHAR(order_month, 'Mon YYYY')
        AS order_month,

    total_orders,
    returned_orders,
    order_return_rate_pct,

    ROUND(
        order_return_rate_pct -
        LAG(order_return_rate_pct)
        OVER (ORDER BY order_month),
        2
    ) AS mom_return_rate_change_pp,

    ordered_units,
    returned_units,
    unit_return_rate_pct
FROM monthly_rates
ORDER BY order_month;


-- Q3: Which product categories and subcategories experience higher return rates and return exposure?
-- ==========================================
-- Q3.1 CATEGORY-LEVEL RETURN ANALYSIS
-- PostgreSQL
-- ==========================================

WITH category_summary AS
(
    SELECT
        category,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT order_id)
            FILTER (WHERE return_quantity > 0)
            AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(return_quantity)
            AS returned_units,

        SUM(
            return_quantity
            * unit_price
            * (1 - discount_pct)
            * (1 - refund_deduction_pct)
        ) AS estimated_refund_exposure
    FROM vw_ecommerce_returns_clean
    GROUP BY category
),

category_metrics AS
(
    SELECT
        *,

        ROUND(
            100.0 * returned_orders /
            NULLIF(total_orders, 0),
            2
        ) AS order_return_rate_pct,

        ROUND(
            100.0 * returned_units /
            NULLIF(ordered_units, 0),
            2
        ) AS unit_return_rate_pct,

        ROUND(
            100.0 * returned_units /
            NULLIF(SUM(returned_units) OVER (), 0),
            2
        ) AS returned_unit_contribution_pct,

        ROUND(
            estimated_refund_exposure::NUMERIC,
            2
        ) AS estimated_refund_value
    FROM category_summary
)
SELECT
    category,
    total_orders,
    returned_orders,
    order_return_rate_pct,
    ordered_units,
    returned_units,
    unit_return_rate_pct,
    returned_unit_contribution_pct,
    estimated_refund_value
FROM category_metrics
ORDER BY returned_units DESC;



-- ==========================================
-- Q3.2 SUBCATEGORY-LEVEL RETURN ANALYSIS
-- PostgreSQL
-- ==========================================

WITH subcategory_summary AS
(
    SELECT
        category,
        subcategory,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT order_id)
            FILTER (WHERE return_quantity > 0)
            AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(return_quantity)
            AS returned_units,

        SUM(
            return_quantity
            * unit_price
            * (1 - discount_pct)
            * (1 - refund_deduction_pct)
        ) AS estimated_refund_exposure
    FROM vw_ecommerce_returns_clean
    GROUP BY
        category,
        subcategory
),
subcategory_metrics AS
(
    SELECT
        *,

        ROUND(
            100.0 * returned_orders /
            NULLIF(total_orders, 0),
            2
        ) AS order_return_rate_pct,

        ROUND(
            100.0 * returned_units /
            NULLIF(ordered_units, 0),
            2
        ) AS unit_return_rate_pct,

        ROUND(
            100.0 * returned_units /
            NULLIF(SUM(returned_units) OVER (), 0),
            2
        ) AS returned_unit_contribution_pct,

        ROUND(
            estimated_refund_exposure::NUMERIC,
            2
        ) AS estimated_refund_value
    FROM subcategory_summary
)
SELECT
    category,
    subcategory,
    total_orders,
    returned_orders,
    order_return_rate_pct,
    ordered_units,
    returned_units,
    unit_return_rate_pct,
    returned_unit_contribution_pct,
    estimated_refund_value
FROM subcategory_metrics
ORDER BY returned_units DESC;

--Which products contribute disproportionately to estimated refund exposure?
-- ==============================================
-- QUESTION 4: PRODUCT-LEVEL RETURN RISK ANALYSIS
-- ==============================================

WITH product_summary AS
(
    SELECT
        product_id,
        product_name,
        category,
        subcategory,
        brand,

        COUNT(DISTINCT order_id)
            AS product_orders,

        COUNT(DISTINCT order_id)
            FILTER (
                WHERE return_quantity > 0
            ) AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(return_quantity)
            AS returned_units,

        -- Discounted product sales, excluding shipping
        SUM(
            quantity::NUMERIC
            * unit_price
            * (1 - discount_pct)
        ) AS discounted_product_sales,

        -- Estimated refund exposure
        SUM(
            return_quantity::NUMERIC
            * unit_price
            * (1 - discount_pct)
            * (1 - refund_deduction_pct)
        ) AS estimated_refund_exposure
    FROM vw_ecommerce_returns_clean
    GROUP BY
        product_id,
        product_name,
        category,
        subcategory,
        brand
),
product_metrics AS
(
    SELECT
        *,
        ROUND(
            100.0 * returned_orders
            / NULLIF(product_orders, 0),
            2
        ) AS order_return_rate_pct,

        ROUND(
            100.0 * returned_units
            / NULLIF(ordered_units, 0),
            2
        ) AS unit_return_rate_pct,

        ROUND(
            100.0 * estimated_refund_exposure
            / NULLIF(discounted_product_sales, 0),
            2
        ) AS refund_exposure_rate_pct,

        SUM(estimated_refund_exposure)
            OVER () AS portfolio_refund_exposure,

        SUM(discounted_product_sales)
            OVER () AS portfolio_discounted_sales
    FROM product_summary
),
product_shares AS
(
    SELECT
        *,

        ROUND(
            100.0 * estimated_refund_exposure
            / NULLIF(portfolio_refund_exposure, 0),
            2
        ) AS refund_share_pct,

        ROUND(
            100.0 * discounted_product_sales
            / NULLIF(portfolio_discounted_sales, 0),
            2
        ) AS sales_share_pct,

        (
            estimated_refund_exposure
            / NULLIF(portfolio_refund_exposure, 0)
        )
        /
        NULLIF(
            discounted_product_sales
            / NULLIF(portfolio_discounted_sales, 0),
            0
        ) AS exposure_index
    FROM product_metrics
)
SELECT
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    product_orders,
    returned_orders,
    order_return_rate_pct,
    ordered_units,
    returned_units,
    unit_return_rate_pct,

    ROUND(discounted_product_sales, 2)
        AS discounted_product_sales,

    ROUND(estimated_refund_exposure, 2)
        AS estimated_refund_exposure,

    refund_exposure_rate_pct,
    refund_share_pct,
    sales_share_pct,

    ROUND(exposure_index, 2)
        AS refund_exposure_index
FROM product_shares
ORDER BY estimated_refund_exposure DESC;


-- How does return performance differ across sales channels and customer segments
-- ==========================================
-- Q5.1 SALES CHANNEL RETURN ANALYSIS
-- ==========================================

WITH channel_summary AS
(
    SELECT
        sales_channel,

        COUNT(DISTINCT customer_id)
            AS total_customers,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT order_id)
            FILTER (
                WHERE return_quantity > 0
            ) AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(return_quantity)
            AS returned_units
    FROM vw_ecommerce_returns_clean
    GROUP BY sales_channel
)
SELECT
    sales_channel,
    total_customers,
    total_orders,
    returned_orders,

    ROUND(
        100.0 * returned_orders /
        NULLIF(total_orders, 0),
        2
    ) AS order_return_rate_pct,

    ordered_units,
    returned_units,

    ROUND(
        100.0 * returned_units /
        NULLIF(ordered_units, 0),
        2
    ) AS unit_return_rate_pct,

    ROUND(
        100.0 * returned_units /
        NULLIF(SUM(returned_units) OVER (), 0),
        2
    ) AS returned_unit_contribution_pct
FROM channel_summary
ORDER BY order_return_rate_pct DESC;


-- ==========================================
-- Q5.2 CUSTOMER SEGMENT RETURN ANALYSIS
-- ==========================================

WITH segment_summary AS
(
    SELECT
        customer_segment,

        COUNT(DISTINCT customer_id)
            AS total_customers,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT order_id)
            FILTER (
                WHERE return_quantity > 0
            ) AS returned_orders,

        SUM(quantity)
            AS ordered_units,

        SUM(return_quantity)
            AS returned_units
    FROM vw_ecommerce_returns_clean
    GROUP BY customer_segment
)

SELECT
    customer_segment,
    total_customers,
    total_orders,
    returned_orders,

    ROUND(
        100.0 * returned_orders /
        NULLIF(total_orders, 0),
        2
    ) AS order_return_rate_pct,

    ordered_units,
    returned_units,

    ROUND(
        100.0 * returned_units /
        NULLIF(ordered_units, 0),
        2
    ) AS unit_return_rate_pct,

    ROUND(
        100.0 * returned_units /
        NULLIF(SUM(returned_units) OVER (), 0),
        2
    ) AS returned_unit_contribution_pct
FROM segment_summary
ORDER BY order_return_rate_pct DESC;


-- Q5.3 SUPPORTING BREAKDOWN: SALES CHANNEL BY CUSTOMER SEGMENT
-- This supports the combined Page 1 Power BI visual; it is not an additional business question.
WITH channel_segment_summary AS
(
    SELECT
        customer_segment,
        sales_channel,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(DISTINCT order_id)
            FILTER (WHERE return_quantity > 0) AS returned_orders,
        SUM(quantity) AS ordered_units,
        SUM(return_quantity) AS returned_units
    FROM vw_ecommerce_returns_clean
    GROUP BY customer_segment, sales_channel
)
SELECT
    customer_segment,
    sales_channel,
    total_orders,
    returned_orders,
    ROUND(
        100.0 * returned_orders / NULLIF(total_orders, 0),
        2
    ) AS order_return_rate_pct,
    ordered_units,
    returned_units,
    ROUND(
        100.0 * returned_units / NULLIF(ordered_units, 0),
        2
    ) AS unit_return_rate_pct
FROM channel_segment_summary
ORDER BY customer_segment, order_return_rate_pct DESC, sales_channel;


-- How quickly are products returned after delivery?

-- ==========================================
-- Q6.1 RETURN-DATE SEQUENCE VALIDATION
-- Check negative intervals before calculating return timing.
-- ==========================================

SELECT
    COUNT(*) FILTER (
        WHERE return_quantity > 0
          AND delivery_date IS NOT NULL
          AND return_date IS NOT NULL
    ) AS returned_lines_with_both_dates,

    COUNT(*) FILTER (
        WHERE return_quantity > 0
          AND delivery_date IS NOT NULL
          AND return_date IS NOT NULL
          AND return_date < delivery_date
    ) AS invalid_negative_return_intervals,

    COUNT(*) FILTER (
        WHERE return_quantity > 0
          AND delivery_date IS NOT NULL
          AND return_date = delivery_date
    ) AS zero_day_returns
FROM vw_ecommerce_returns_clean;


-- ==========================================
-- Q6.2 OVERALL RETURN TIMING
-- ==========================================

WITH returned_lines AS
(
    SELECT
        order_line_id,
        order_id,

        (return_date - delivery_date)
            AS return_days
    FROM vw_ecommerce_returns_clean
    WHERE return_quantity > 0
      AND delivery_date IS NOT NULL
      AND return_date IS NOT NULL
      AND return_date >= delivery_date
)

SELECT
    COUNT(*) AS returned_order_lines,

    ROUND(
        AVG(return_days)::NUMERIC,
        2
    ) AS average_return_days,

    ROUND(
        PERCENTILE_CONT(0.50)
        WITHIN GROUP (
            ORDER BY return_days
        )::NUMERIC,
        2
    ) AS median_return_days,

    MIN(return_days) AS minimum_return_days,

    MAX(return_days) AS maximum_return_days,

    ROUND(
        PERCENTILE_CONT(0.25)
        WITHIN GROUP (
            ORDER BY return_days
        )::NUMERIC,
        2
    ) AS percentile_25,

    ROUND(
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (
            ORDER BY return_days
        )::NUMERIC,
        2
    ) AS percentile_75,

    ROUND(
        PERCENTILE_CONT(0.90)
        WITHIN GROUP (
            ORDER BY return_days
        )::NUMERIC,
        2
    ) AS percentile_90
FROM returned_lines;



-- ==========================================
-- Q6.3 RETURN-TIME DISTRIBUTION
-- ==========================================

WITH returned_lines AS
(
    SELECT
        order_line_id,
        return_quantity,

        (return_date - delivery_date)
            AS return_days
    FROM vw_ecommerce_returns_clean
    WHERE return_quantity > 0
      AND delivery_date IS NOT NULL
      AND return_date IS NOT NULL
),

time_bands AS
(
    SELECT

        CASE
            WHEN return_days = 0 THEN '0 Days'
            WHEN return_days BETWEEN 1 AND 7 THEN '1-7 Days'
            WHEN return_days BETWEEN 8 AND 14 THEN '8-14 Days'
            WHEN return_days BETWEEN 15 AND 21 THEN '15-21 Days'
            WHEN return_days BETWEEN 22 AND 28 THEN '22-28 Days'
            WHEN return_days >= 29 THEN '29+ Days'
        END AS return_period,

        CASE
            WHEN return_days = 0 THEN 1
            WHEN return_days BETWEEN 1 AND 7 THEN 2
            WHEN return_days BETWEEN 8 AND 14 THEN 3
            WHEN return_days BETWEEN 15 AND 21 THEN 4
            WHEN return_days BETWEEN 22 AND 28 THEN 5
            WHEN return_days >= 29 THEN 6
        END AS period_order,
        return_quantity
    FROM returned_lines
    WHERE return_days >= 0
),

band_summary AS
(
    SELECT
        return_period,
        period_order,
        COUNT(*) AS returned_order_lines,
        SUM(return_quantity) AS returned_units
    FROM time_bands
    GROUP BY
        return_period,
        period_order
)
SELECT
    return_period,
    returned_order_lines,

    ROUND(
        100.0 * returned_order_lines /
        SUM(returned_order_lines) OVER (),
        2
    ) AS line_contribution_pct,

    returned_units,

    ROUND(
        100.0 * returned_units /
        SUM(returned_units) OVER (),
        2
    ) AS unit_contribution_pct
FROM band_summary
ORDER BY period_order;



-- ==========================================
-- Q6.4 CATEGORY-WISE RETURN TIMING
-- ==========================================

SELECT
    category,

    COUNT(*) AS returned_order_lines,
    SUM(return_quantity) AS returned_units,
	
    ROUND(
        AVG(return_date - delivery_date)::NUMERIC,
        2
    ) AS average_return_days,

    PERCENTILE_CONT(0.50)
        WITHIN GROUP (
            ORDER BY return_date - delivery_date
        ) AS median_return_days,

    MIN(return_date - delivery_date)
        AS minimum_return_days,

    MAX(return_date - delivery_date)
        AS maximum_return_days
FROM vw_ecommerce_returns_clean
WHERE return_quantity > 0
  AND delivery_date IS NOT NULL
  AND return_date IS NOT NULL
  AND return_date >= delivery_date
GROUP BY category
ORDER BY average_return_days DESC;


--Is there an association between discount levels and return behaviour?

-- ==========================================
-- Q7.1 DISCOUNT DATA VALIDATION
-- Expected valid range: 0 to 0.30 (0% to 30%).
-- ==========================================

SELECT
    COUNT(*) AS total_order_lines,
    COUNT(*) FILTER (WHERE discount_pct IS NULL) AS missing_discount_pct,
    COUNT(*) FILTER (WHERE discount_pct < 0) AS negative_discount_pct,
    COUNT(*) FILTER (WHERE discount_pct > 0.30) AS discount_above_30_pct,
    MIN(discount_pct) AS minimum_discount_pct,
    MAX(discount_pct) AS maximum_discount_pct
FROM vw_ecommerce_returns_clean;


-- ==========================================
-- Q7.2 RETURN PERFORMANCE BY DISCOUNT BAND
-- Agreed discount-band definitions; reconcile the Power BI measure to this SQL definition before publishing.
-- ==========================================

WITH discount_bands AS
(
    SELECT
        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct < 0 THEN 'Invalid (<0%)'
            WHEN discount_pct = 0 THEN '0%'
            WHEN discount_pct <= 0.10 THEN '>0-10%'
            WHEN discount_pct <= 0.20 THEN '>10-20%'
            WHEN discount_pct <= 0.30 THEN '>20-30%'
            ELSE '>30%'
        END AS discount_band,

        CASE
            WHEN discount_pct IS NULL THEN 7
            WHEN discount_pct < 0 THEN 8
            WHEN discount_pct = 0 THEN 1
            WHEN discount_pct <= 0.10 THEN 2
            WHEN discount_pct <= 0.20 THEN 3
            WHEN discount_pct <= 0.30 THEN 4
            ELSE 5
        END AS band_order,

        quantity,
        COALESCE(return_quantity, 0) AS return_quantity
    FROM vw_ecommerce_returns_clean
),
discount_summary AS
(
    SELECT
        discount_band,
        band_order,
        COUNT(*) AS total_order_lines,
        COUNT(*) FILTER (WHERE return_quantity > 0) AS returned_order_lines,
        SUM(quantity) AS ordered_units,
        SUM(return_quantity) AS returned_units
    FROM discount_bands
    GROUP BY discount_band, band_order
)
SELECT
    discount_band,
    total_order_lines,
    returned_order_lines,
    ROUND(
        100.0 * returned_order_lines / NULLIF(total_order_lines, 0),
        2
    ) AS line_return_rate_pct,
    ordered_units,
    returned_units,
    ROUND(
        100.0 * returned_units / NULLIF(ordered_units, 0),
        2
    ) AS unit_return_rate_pct
FROM discount_summary
ORDER BY band_order;


-- ==========================================
-- Q7.3 LINE-LEVEL PEARSON CORRELATION
-- Discount percentage vs binary return indicator.
-- Includes records with valid discount (0 to 0.30)
-- and a non-null return_quantity.
-- ==========================================

SELECT
    COUNT(*) AS eligible_order_lines,
    COUNT(*) FILTER (WHERE return_quantity > 0) AS returned_order_lines,
    ROUND(
        CORR(
            discount_pct::DOUBLE PRECISION,
            (CASE WHEN return_quantity > 0 THEN 1.0 ELSE 0.0 END)::DOUBLE PRECISION
        )::NUMERIC,
        4
    ) AS pearson_correlation
FROM vw_ecommerce_returns_clean
WHERE discount_pct BETWEEN 0 AND 0.30
  AND return_quantity IS NOT NULL;
