# Data Dictionary

The supplied CSV contains 4,286 order-line records and 26 columns. Percentage fields are stored as decimal fractions (for example, `0.15` = 15%).

| Column | Group | Definition |
|---|---|---|
| `order_line_id` | Identifier | Unique identifier for an order line. |
| `order_id` | Identifier | Order identifier; repeats when an order contains multiple product lines. |
| `order_date` | Date | Date the customer placed the order; used for monthly order cohorts and the report date slicer. |
| `customer_id` | Identifier | Pseudonymous customer identifier. |
| `customer_segment` | Customer | Customer grouping used for segment-level return analysis. |
| `customer_city` | Customer geography | City associated with the customer. |
| `customer_state` | Customer geography | State associated with the customer. |
| `product_id` | Product | Product identifier. |
| `product_name` | Product | Product display name. |
| `category` | Product | High-level product category. |
| `subcategory` | Product | Product subcategory within category. |
| `brand` | Product | Product brand. |
| `sales_channel` | Sales | Channel through which the order was placed. |
| `payment_method` | Sales | Payment method recorded for the order line. |
| `quantity` | Order line | Number of units ordered on the line. |
| `unit_price` | Product / financial | Unit selling price before the line discount; dataset currency is not specified. |
| `unit_cost` | Product / financial | Recorded unit cost; not used in the refund-exposure calculation. |
| `discount_pct` | Sales / financial | Discount fraction applied to the line (for example, 0.10 represents 10%). |
| `shipping_fee` | Sales / financial | Shipping fee recorded for the order line. |
| `delivery_date` | Date | Date the product line was delivered. |
| `return_flag` | Returns | Y/N flag indicating whether the line was returned. |
| `return_date` | Date | Date the returned product line was recorded as returned; null for non-returned lines. |
| `return_reason` | Returns | Source return-reason field. Retained in the extract/cleaning view but excluded from the approved analysis scope. |
| `return_quantity` | Returns | Number of units returned from the order line. |
| `refund_deduction_pct` | Financial | Fraction deducted from the discounted line value when estimating refund exposure. |
| `product_rating` | Product feedback | Recorded product rating from 1 to 5; has missing values and is not used in the final analysis. |
