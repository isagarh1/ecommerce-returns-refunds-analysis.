# E-commerce Returns & Refunds Analysis

**Tools:** PostgreSQL · SQL · Power BI · DAX  
**Dataset:** 4,286 order lines · 3,100 distinct orders · 2025 order cohort

An end-to-end portfolio project analysing e-commerce returns, product/category exposure, channel and customer-segment performance, return timing, and discount-related behaviour.

> **Publication status:** The supplied PBIX and screenshots are included for reference, but a few Power BI presentation/reconciliation checks remain. Complete [`docs/power_bi_publication_checklist.md`](docs/power_bi_publication_checklist.md) before presenting this repository as final. Confirm dataset redistribution rights before making the CSV public.

## Business problem

The business needs consolidated visibility into return performance and estimated refund exposure. The analysis identifies where returns are concentrated across monthly order cohorts, product categories and subcategories, individual products, sales channels and customer segments. It also examines how long products take to be returned and whether discount bands are associated with different return behaviour.

## Key metrics

| Metric | Result |
|---|---:|
| Total orders | **3,100** |
| Returned orders | **745** |
| Order return rate | **24.03%** |
| Ordered units | **6,175** |
| Returned units | **1,113** |
| Unit return rate | **18.02%** |
| Estimated refund exposure | **3.82M dataset currency units** |

Estimated refund exposure is an estimate based on returned quantity, unit price, discount and refund-deduction percentages. It is **not actual refunds paid, refund leakage, realised loss or savings**. The dataset does not specify a currency.

## Approved business questions

1. What is the overall return performance of the business?
2. How are returns changing across monthly order cohorts?
3. Which product categories and subcategories experience higher return rates and return exposure?
4. Which products contribute disproportionately to estimated refund exposure, and which have higher return risk?
5. How does return performance differ across sales channels and customer segments?
6. How quickly are products returned after delivery?
7. Is there an association between discount levels and return behaviour?

Return-reason analysis, Pareto analysis and average-discount comparison are excluded from the final scope. Pearson correlation is retained as a supporting SQL result under Q7 and is not displayed as a dashboard KPI.

## Key findings

- **Fashion** has the highest category order return rate (**26.15%**).
- **Electronics** has the highest category estimated refund exposure (**1.56M** dataset currency units).
- **Men's Clothing** has the highest subcategory order return rate (**29.83%**).
- **Electronics / Smart Devices** has the highest subcategory estimated exposure (**780,955.51** dataset currency units).
- The top-five product list is led by **PixelNest Smart Watch** (**267,148.36** estimated exposure); **SonicBay Bluetooth Speaker** has a **36.59%** order return rate and a **2.35** exposure index.
- **Marketplace** has the highest overall channel order return rate (**26.67%**).
- Average delivery-to-return interval is **14.88 days**; the 22–28-day band represents **26.26%** of valid returned lines.
- Pearson correlation between discount percentage and a binary returned-line indicator is **+0.0333**, an extremely weak positive linear association, not evidence of causation.

See [`docs/key_findings_and_management_recommendations.md`](docs/key_findings_and_management_recommendations.md) for detailed tables and management takeaways.

## Power BI dashboard

### Page 1 — Returns Performance Overview

![Returns Performance Overview](power_bi/screenshots/01_returns_performance_overview.png)

### Page 2 — Product, Returns & Financial Impact

![Product, Returns & Financial Impact](power_bi/screenshots/02_product_returns_financial_impact.png)

The uploaded Page 2 subtitle still mentions return reasons and the matrix hierarchy is collapsed in the screenshot. Refresh both after completing the publication checklist.

## Technical workflow

```mermaid
flowchart TD
    A[CSV order-line extract] --> B[PostgreSQL staging table: ecommerce_returns_raw]
    B --> C[Cleaning view: vw_ecommerce_returns_clean]
    C --> D[Seven-question SQL analysis]
    C --> E[Power BI fact and dimension model]
    D --> F[Validated KPIs and analytical outputs]
    E --> G[Two-page interactive dashboard]
    F --> G
```

### SQL execution order

1. Run [`sql/00_create_raw_table.sql`](sql/00_create_raw_table.sql) to create the staging table.
2. Import [`data/cleaned_data.csv`](data/cleaned_data.csv) into `public.ecommerce_returns_raw` (CSV, header row, UTF-8, blank fields as NULL).
3. Run [`sql/01_create_clean_view.sql`](sql/01_create_clean_view.sql) to create `vw_ecommerce_returns_clean`.
4. Run [`sql/02_analysis_7_questions.sql`](sql/02_analysis_7_questions.sql) section by section.

The SQL file selection and rationale are documented in [`docs/sql_script_selection.md`](docs/sql_script_selection.md). The earlier eight-question script is not included in the active repository because it contains superseded analysis.

## Repository structure

```text
E-commerce-Returns-Refunds-Analysis/
├── README.md
├── data/
│   ├── README.md
│   └── cleaned_data.csv
├── sql/
│   ├── 00_create_raw_table.sql
│   ├── 01_create_clean_view.sql
│   └── 02_analysis_7_questions.sql
├── power_bi/
│   ├── Ecommerce_Returns_Refunds.pbix
│   └── screenshots/
│       ├── 01_returns_performance_overview.png
│       ├── 02_product_returns_financial_impact.png
│       └── README.md
└── docs/
    ├── business_problem_and_scope.md
    ├── data_dictionary.md
    ├── data_quality_and_validation.md
    ├── kpi_definitions.md
    ├── key_findings_and_management_recommendations.md
    ├── technical_methodology_assumptions_limitations.md
    ├── sql_script_selection.md
    ├── power_bi_publication_checklist.md
    └── resume_bullets.md
```

## Data quality and limitations

- No duplicate order-line IDs were found in the supplied CSV.
- `return_flag` and `return_quantity` are consistent in the supplied extract.
- All 792 returned lines have valid delivery and return dates; observed intervals range from 1 to 28 days.
- Product rating is missing for 2,180 rows and is not used in the final analysis.
- The source does not specify currency or an independently documented extraction timestamp/observation window.
- The analysis is descriptive; no causal or predictive claims are made.

Full checks are in [`docs/data_quality_and_validation.md`](docs/data_quality_and_validation.md). KPI definitions are in [`docs/kpi_definitions.md`](docs/kpi_definitions.md). Methodology and assumptions are in [`docs/technical_methodology_assumptions_limitations.md`](docs/technical_methodology_assumptions_limitations.md).

## Management takeaways

Prioritise high-exposure products, investigate Fashion's higher return frequency separately from Electronics' financial exposure, monitor channel/segment differences, review return timing by category, and treat discount-band results as descriptive rather than causal.

## Dataset usage

The supplied CSV is included for reproducibility. Confirm ownership or redistribution permission before publishing it in a public repository. If permission is unavailable, remove the CSV and replace it with a small synthetic sample or documented acquisition instructions.
