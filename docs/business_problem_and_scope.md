# Business Problem & Analytical Scope

## Business problem

The business needs a consolidated view of e-commerce returns to understand overall return performance, monthly order-cohort trends, category and subcategory exposure, product-level return risk, channel and customer-segment differences, return timing after delivery, and discount-related return behaviour. The project uses PostgreSQL and Power BI to analyse historical order-line data, quantify estimated refund exposure, and provide evidence-based management recommendations.

## Approved business questions (seven)

1. What is the overall return performance of the business?
2. How are returns changing across monthly order cohorts?
3. Which product categories and subcategories experience higher return rates and return exposure?
4. Which products contribute disproportionately to estimated refund exposure, and which have higher return risk?
5. How does return performance differ across sales channels and customer segments?
6. How quickly are products returned after delivery?
7. Is there an association between discount levels and return behaviour?

## Scope boundaries

- Return-reason analysis is excluded from the approved seven-question scope. The source field remains in the CSV and cleaning view, but it is not used in the final analytical outputs.
- Pareto / cumulative return-reason analysis is excluded.
- Average-discount comparison between returned and non-returned lines is excluded.
- Pearson correlation is retained as a supporting SQL analysis under Q7; it is not a dashboard KPI.
- The project is descriptive and diagnostic. It does not establish causation or proven operational root causes.
- No machine learning or predictive modelling is included.

## Reporting period and grain

- Data grain: one row per order line.
- Order cohort period: 1 January 2025 to 31 December 2025.
- Delivery dates extend into January 2026; return dates extend through 4 February 2026. This is expected when analysing returns against 2025 order cohorts.
- The Page 1 Date table slicer filters the order-date cohort, not the return date.
