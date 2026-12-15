# SQL Script Review & Selection

Three SQL files were supplied for review. They serve different purposes.

| File supplied | Purpose | Scope fit | Decision |
|---|---|---|---|
| `Questions_Analysis(1).sql` | Earlier analytical script (912 lines) | Eight-question version; still includes Q3 return-reason Pareto analysis and Q8.3 average-discount comparison; does not include the approved Pearson correlation query. | **Do not use as the project analysis script.** |
| `Ecommerce_Returns_SQL_Analysis_PostgreSQL_7Q(2).sql` | Current analytical script (877 lines) | Matches the approved seven questions; excludes return-reason outputs and average-discount comparison; includes Pearson correlation and additional return-status, quantity, date-sequence and discount validation. | **Selected canonical analysis script.** |
| `clean_file.sql` | Data cleaning / standardization view | Creates `vw_ecommerce_returns_clean` from `ecommerce_returns_raw`; it is a prerequisite for the analysis script, not an alternative analytical script. | **Include as the cleaning step.** |

## Repository execution order

1. `sql/00_create_raw_table.sql` — create the staging table.
2. Import `data/cleaned_data.csv` into `public.ecommerce_returns_raw`.
3. `sql/01_create_clean_view.sql` — create `vw_ecommerce_returns_clean`.
4. `sql/02_analysis_7_questions.sql` — run validation and Q1–Q7.

The earlier eight-question file is not included in the active repository to avoid competing versions of the project scope.

## Reproducibility addition

A supporting Q5.3 query was added to the selected script to reproduce the combined Page 1 breakdown by `customer_segment` and `sales_channel`. This remains within Q5 and does not introduce an eighth business question.
