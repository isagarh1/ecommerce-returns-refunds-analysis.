# Technical Methodology, Assumptions & Limitations

## Processing workflow

1. Load the supplied 26-column CSV into the PostgreSQL staging table `ecommerce_returns_raw`.
2. Create `vw_ecommerce_returns_clean` using the provided cleaning view script.
3. Execute the approved seven-question analysis script section by section.
4. Use the outputs to build the Power BI semantic model and two-page report.
5. Reconcile Power BI measures against the SQL definitions before publishing.

## SQL methods used

- Common Table Expressions (CTEs) to stage calculations.
- Conditional aggregation with PostgreSQL `FILTER`.
- Window functions including `LAG()` and portfolio-level `SUM() OVER()`.
- Date functions including `DATE_TRUNC()` and date subtraction.
- Percentiles using `PERCENTILE_CONT()`.
- Pearson correlation using `CORR()`.
- `NULLIF()` to protect ratio calculations from zero denominators.

## Power BI report

### Page 1 — Returns Performance Overview

- KPI cards: Total Orders, Returned Orders, Order Return Rate %, Returned Units, Unit Return Rate %, Estimated Refund Exposure.
- Monthly Order Return Rate Trend.
- Order Return Rate by Category.
- Order Return Rate by Sales Channel and Customer Segment.
- Order Date, Category, Sales Channel and Customer Segment slicers.

### Page 2 — Product, Returns & Financial Impact

- Estimated Refund Exposure by Product Category.
- Top 5 Products by Estimated Refund Exposure.
- Category / Subcategory matrix with order return rate, returned orders and estimated exposure.
- Average Return Days by Product Category.
- Line Return Rate by Discount Band.
- Returned Lines by Days After Delivery.
- Order Date, Category and Sales Channel slicers.

## Assumptions

- A returned order is a distinct order with at least one order line where `return_quantity > 0`.
- A returned order line is counted once for line-return-rate analysis, regardless of the number of units returned on that line.
- Percentage columns are stored as decimal fractions (e.g. `0.10` = 10%).
- The 2025 order-date cohort is evaluated using the return records present in the supplied extract, which include return dates through 4 February 2026.
- Estimated refund exposure uses the supplied unit price, discount and refund-deduction percentages. Shipping is excluded.

## Limitations

- The dataset does not state the currency; no currency symbol should be assumed.
- Estimated refund exposure is not an actual refund transaction or realised financial loss.
- The data is observational and cannot establish that discounts, channels, products or customer characteristics cause returns.
- The source does not provide an independently documented extraction timestamp or formal return-observation-window specification.
- Product rating is missing for approximately half of the order lines and is excluded from the analysis.
- Return reason is retained as a source field but excluded from the approved final analysis scope.
- No machine learning or predictive modelling is performed.

## Power BI model review items

The uploaded PBIX contains a central `fact_orders` table and dimension objects including `dim_channel`, `dim_customers`, `dim_products`, `dim_return_reason`, `Dim_Date` and `Calendar_table`, plus measure tables. The final report scope excludes return-reason analysis. Review the unused `dim_return_reason` object and confirm whether both date/calendar tables are required before describing the model as a specific table-count star schema.
