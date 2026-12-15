/*
E-commerce Returns & Refunds Analysis
Step 2: Create the standardized analytical view.
Input: public.ecommerce_returns_raw
Output: public.vw_ecommerce_returns_clean

The source return_reason field is standardized in this view because it exists
in the source extract; return-reason analysis is excluded from the approved
seven-question project scope and is not used by the analysis SQL.
*/
-- ============================================
-- E-COMMERCE RETURNS: DATA CLEANING
-- PostgreSQL
-- Source: ecommerce_returns_raw
-- Output: vw_ecommerce_returns_clean
-- ============================================

CREATE OR REPLACE VIEW vw_ecommerce_returns_clean AS

SELECT
    TRIM(order_line_id) AS order_line_id,
    TRIM(order_id) AS order_id,
    order_date,
    TRIM(customer_id) AS customer_id,
    TRIM(customer_segment) AS customer_segment,
    TRIM(customer_city) AS customer_city,
    TRIM(customer_state) AS customer_state,
    TRIM(product_id) AS product_id,
    TRIM(product_name) AS product_name,
    TRIM(category) AS category,
    TRIM(subcategory) AS subcategory,
    TRIM(brand) AS brand,

    -- 1. Standardize Sales Channel
    CASE
        WHEN LOWER(TRIM(sales_channel)) = 'website'
            THEN 'Website'
        WHEN LOWER(TRIM(sales_channel)) = 'mobile app'
            THEN 'Mobile App'
        WHEN LOWER(TRIM(sales_channel)) = 'marketplace'
            THEN 'Marketplace'
        WHEN LOWER(TRIM(sales_channel)) = 'offline store'
            THEN 'Offline Store'
        ELSE TRIM(sales_channel)
    END AS sales_channel,

    -- 2. Standardize Payment Method
    CASE
        WHEN LOWER(TRIM(payment_method)) = 'upi'
            THEN 'UPI'
        WHEN LOWER(TRIM(payment_method)) = 'credit card'
            THEN 'Credit Card'
        WHEN LOWER(TRIM(payment_method)) = 'debit card'
            THEN 'Debit Card'
        WHEN LOWER(TRIM(payment_method))
             IN ('cash on delivery', 'cod')
            THEN 'Cash on Delivery'
        WHEN LOWER(TRIM(payment_method)) = 'wallet'
            THEN 'Wallet'
        WHEN LOWER(TRIM(payment_method)) = 'net banking'
            THEN 'Net Banking'
        WHEN LOWER(TRIM(payment_method)) = 'cash'
            THEN 'Cash'
        ELSE TRIM(payment_method)
    END AS payment_method,

    quantity,
    unit_price,
    unit_cost,
    discount_pct,
    shipping_fee,
    delivery_date,

    -- 3. Standardize Return Flag
    CASE
        WHEN LOWER(TRIM(return_flag))
             IN ('yes', 'y', 'returned')
            THEN 'Y'
        WHEN LOWER(TRIM(return_flag))
             IN ('no', 'n', 'not returned')
            THEN 'N'
        ELSE UPPER(TRIM(return_flag))
    END AS return_flag,

    return_date,

    -- 4. Standardize Return Reason
    CASE
        WHEN return_reason IS NULL
             OR TRIM(return_reason) = ''
            THEN NULL

        WHEN LOWER(TRIM(return_reason))
             IN ('product not as expected', 'not as expected')
            THEN 'Product Not As Expected'

        WHEN LOWER(TRIM(return_reason)) = 'wrong size'
            THEN 'Wrong Size'

        WHEN LOWER(TRIM(return_reason)) = 'damaged product'
            THEN 'Damaged Product'

        WHEN LOWER(TRIM(return_reason)) = 'quality issue'
            THEN 'Quality Issue'

        WHEN LOWER(TRIM(return_reason)) = 'wrong item'
            THEN 'Wrong Item'

        WHEN LOWER(TRIM(return_reason)) = 'defective product'
            THEN 'Defective Product'

        WHEN LOWER(TRIM(return_reason)) = 'late delivery'
            THEN 'Late Delivery'

        WHEN LOWER(TRIM(return_reason)) = 'changed mind'
            THEN 'Changed Mind'

        ELSE TRIM(return_reason)
    END AS return_reason,

    return_quantity,
    refund_deduction_pct,
    product_rating
FROM ecommerce_returns_raw;

SELECT * FROM vw_ecommerce_returns_clean LIMIT 10;
