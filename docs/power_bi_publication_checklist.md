# Power BI Publication Checklist

The `.pbix` file and screenshots are included as supplied. Complete these checks before treating the GitHub repository as a final public portfolio deliverable:

- [ ] Replace the Page 2 subtitle phrase **“Return reasons”** with **“Subcategory Returns”** or **“Subcategory Performance”**. Return-reason analysis is excluded from the approved scope.
- [ ] Expand the Category → Subcategory hierarchy in the Page 2 matrix and export an updated screenshot showing subcategory rows. The uploaded PBIX contains the subcategory field, but the hierarchy is collapsed in the supplied screenshot.
- [ ] Reconcile the Page 2 discount-band DAX measure with SQL Q7.2. The supplied screenshot shows 19.96%, 19.13%, 21.99% and 21.37%; the line-return-rate definition recalculated from the CSV gives 18.90%, 16.63%, 19.49% and 20.19%.
- [ ] Check the unused `dim_return_reason` model object and confirm the intended date/calendar table setup.
- [ ] Re-run the SQL scripts in PostgreSQL and save the output or validation evidence. CSV-level recalculation is not a substitute for execution in PostgreSQL.
- [ ] Confirm that the dataset may be redistributed publicly before pushing `data/cleaned_data.csv` to a public GitHub repository.
- [ ] Replace the two dashboard images in `power_bi/screenshots/` with updated screenshots after the Power BI corrections.
