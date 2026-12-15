# Data Quality & Validation

## Dataset profile (recalculated from the supplied CSV)

| Check | Result |
|---|---:|
| Rows / order lines | 4,286 |
| Columns | 26 |
| Distinct order-line IDs | 4,286 |
| Distinct orders | 3,100 |
| Returned order lines | 792 |
| Returned orders | 745 |
| Order date range | 2025-01-01 to 2025-12-31 |
| Delivery date range | 2025-01-03 to 2026-01-09 |
| Return date range | 2025-01-10 to 2026-02-04 |

## Validation results

| Validation | Result |
|---|---:|
| Duplicate `order_line_id` values | 0 |
| `return_flag = 'Y'` with zero returned quantity | 0 |
| Positive returned quantity without `return_flag = 'Y'` | 0 |
| Negative returned quantity | 0 |
| Returned quantity greater than ordered quantity | 0 |
| Returned lines with both delivery and return dates | 792 |
| Negative delivery-to-return intervals | 0 |
| Zero-day returns | 0 |
| Observed return interval range | 1 to 28 days |

## Missing values

- `return_date`: 3,494 nulls. These correspond to non-returned lines in the supplied data.
- `return_reason`: 3,494 nulls. This field is out of scope; missing values on non-returned lines are expected.
- `product_rating`: 2,180 nulls (50.86%); rating is not used in the final analysis.
- No missing values were found in the remaining columns in the supplied CSV.

## Interpretation

- Repeated `order_id` values are expected because the dataset grain is one row per order line. Do not treat repeated order IDs as duplicate order-line records.
- Order-level metrics use `COUNT(DISTINCT order_id)`; unit-level metrics use summed quantities.
- All returned lines in the supplied CSV have a positive return quantity, a return flag of `Y`, and valid delivery/return dates.
- The checks above were independently recalculated against the CSV. They should also be run in PostgreSQL using the analysis script before describing the database execution as validated.
