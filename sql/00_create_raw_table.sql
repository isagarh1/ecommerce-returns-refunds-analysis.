/*
E-commerce Returns & Refunds Analysis
Step 1: Create the PostgreSQL staging table for data import.
Source file: data/cleaned_data.csv
Grain: one row per order line.
*/

CREATE TABLE IF NOT EXISTS public.ecommerce_returns_raw (
    order_line_id           VARCHAR(30) PRIMARY KEY,
    order_id                VARCHAR(30) NOT NULL,
    order_date              DATE NOT NULL,
    customer_id             VARCHAR(20) NOT NULL,
    customer_segment        VARCHAR(40) NOT NULL,
    customer_city           VARCHAR(80) NOT NULL,
    customer_state          VARCHAR(80) NOT NULL,
    product_id              VARCHAR(20) NOT NULL,
    product_name            VARCHAR(180) NOT NULL,
    category                VARCHAR(60) NOT NULL,
    subcategory             VARCHAR(80) NOT NULL,
    brand                   VARCHAR(80) NOT NULL,
    sales_channel           VARCHAR(40) NOT NULL,
    payment_method          VARCHAR(40) NOT NULL,
    quantity                INTEGER NOT NULL CHECK (quantity > 0),
    unit_price              NUMERIC(14,2) NOT NULL CHECK (unit_price >= 0),
    unit_cost               NUMERIC(14,2) NOT NULL CHECK (unit_cost >= 0),
    discount_pct            NUMERIC(7,4) NOT NULL CHECK (discount_pct BETWEEN 0 AND 0.30),
    shipping_fee            NUMERIC(12,2) NOT NULL CHECK (shipping_fee >= 0),
    delivery_date           DATE NOT NULL,
    return_flag             VARCHAR(5) NOT NULL CHECK (return_flag IN ('Y', 'N')),
    return_date             DATE,
    return_reason           VARCHAR(80),
    return_quantity         INTEGER NOT NULL CHECK (return_quantity BETWEEN 0 AND quantity),
    refund_deduction_pct    NUMERIC(7,4) NOT NULL CHECK (refund_deduction_pct BETWEEN 0 AND 1),
    product_rating          NUMERIC(3,1) CHECK (product_rating BETWEEN 1 AND 5),
    CHECK (order_date <= delivery_date),
    CHECK (
        (return_flag = 'N' AND return_quantity = 0
            AND return_date IS NULL AND return_reason IS NULL)
        OR
        (return_flag = 'Y' AND return_quantity > 0
            AND return_date IS NOT NULL AND return_reason IS NOT NULL
            AND return_date >= delivery_date)
    )
);

/*
Import the CSV into public.ecommerce_returns_raw using pgAdmin's Import/Export
feature (Import, CSV, Header = Yes, delimiter = comma, encoding = UTF8).
The CSV has blank fields for NULL values in return_date, return_reason and
product_rating. Configure empty fields as NULL during import.

If using psql, the equivalent command is:
\copy public.ecommerce_returns_raw FROM 'data/cleaned_data.csv' WITH (FORMAT csv, HEADER true, NULL '')

Do not import the same CSV twice into a populated table; order_line_id is the
primary key and will reject duplicate rows.
*/
