# KPI Definitions

| KPI | Definition | Important detail |
|---|---|---|
| Total Orders | `COUNT(DISTINCT order_id)` | Order-level count, not order-line count. |
| Returned Orders | Distinct orders with at least one line where `return_quantity > 0`. | An order may contain both returned and non-returned lines. |
| Order Return Rate | `Returned Orders / Total Orders × 100` | Measures the proportion of orders with at least one returned line. |
| Ordered Units | `SUM(quantity)` | Quantity ordered across all lines. |
| Returned Units | `SUM(return_quantity)` | Quantity returned across all lines. |
| Unit Return Rate | `Returned Units / Ordered Units × 100` | Not the same as order return rate. |
| Line Return Rate | Returned order lines / total order lines × 100 | Used in SQL Q7 discount-band analysis. |
| Estimated Refund Exposure | `SUM(return_quantity × unit_price × (1 - discount_pct) × (1 - refund_deduction_pct))` | Estimate only; excludes shipping and is not actual refund paid. |
| Discounted Product Sales | `SUM(quantity × unit_price × (1 - discount_pct))` | Product sales denominator used in the product exposure index; shipping excluded. |
| Refund Exposure Rate | `Estimated Refund Exposure / Discounted Product Sales × 100` | A product-level ratio; interpret with sales volume. |
| Refund Exposure Index | `(Product exposure share of portfolio) / (Product discounted-sales share of portfolio)` | Above 1 means the product's exposure share exceeds its sales share. |
| Return Days | `return_date - delivery_date` | Calculated only for returned lines with valid dates and non-negative intervals. |
| Average Return Days | `AVG(return_days)` | Mean interval from delivery to recorded return date. |
| Pearson Correlation | `CORR(discount_pct, binary_return_indicator)` | Descriptive linear association, not causation. |

## Financial interpretation

The source data does not identify a currency. Report monetary values as **dataset currency units** and do not add a currency symbol unless the currency is confirmed. Estimated refund exposure must not be described as actual refunds, refund leakage, realised loss, savings, or profit impact.
