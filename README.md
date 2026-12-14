# Claims Investigation & Risk Analytics

## Project overview
This portfolio project analyses **100 fictional claims** using a sanitised, de-identified dataset. It demonstrates SQL analysis, Excel reporting, claims outcome analysis and dashboard-ready visualisation.

**Data and confidentiality note:** The source workbook describes the records as fictional training data. This repository uses a sanitised analytical extract: original seller/order identifiers and detailed policy/rule wording are excluded; category labels and review reasons are generalised. Do not add employer-confidential records, proprietary policy text or identifiable customer/seller information.

## Business questions
- What is the distribution of Grant and No Grant outcomes?
- How do claim counts and claim values differ across claim categories?
- Which broad review-reason groups account for the most claims?
- How do outcomes vary by seller eligibility?
- What are the average claim age and claim amount by outcome?
- Which high-value claims may merit additional review?

## Files
| File | Purpose |
|---|---|
| `claims_investigation_data.csv` | Sanitised, de-identified fictional dataset |
| `SQL_Claims_Analytics.sql` | SQL queries for KPIs, category analysis, review reasons and ranking |
| `Claims_Analytics_Excel.xlsx` | Sanitised data, KPI summary and analysis sheets |
| `Chart_Decision_Distribution.png` | Grant / No Grant distribution |
| `Chart_Claim_Value_by_Category.png` | Claim value by category |
| `Chart_Review_Reason_Groups.png` | Claims by broad review-reason group |
| `README.md` | Project documentation |

## Dataset fields
- `Claim_ID`: regenerated portfolio identifier.
- `Claim_Category`: generalised claim category.
- `Claim_Status`: simplified shipment status.
- `Claim_Amount_INR`: claim amount.
- `Seller_Eligibility`: generalised eligibility status.
- `Transaction_Validated`: transaction validation indicator.
- `Related_Party_Flag`: related-party indicator.
- `Claim_Age_Days`, `Debit_Age_Days`, `Tracking_Age_Days`: age measures from the training workbook.
- `Evidence_Status`: generalised evidence result.
- `Decision_Reason_Group`: broad, non-policy-specific reason category.
- `Final_Decision`: Grant or No Grant outcome from the supplied workbook.

## Tools and methods
- SQL: aggregations, CASE expressions, CTE and window-function example.
- Excel: KPI summaries, category analysis and review-reason analysis.
- Power BI-ready CSV: can be imported to build an interactive report.
- Python: used to prepare the sanitised dataset and static charts.

## Important limitations
- The records are fictional training data, not production business records.
- The dataset contains 100 claims from a single queue/reference context; it should not be used to infer real-world fraud rates or policy effectiveness.
- The charts are static PNGs, not a native Power BI `.pbix` file. Build a native Power BI report before claiming hands-on Power BI dashboard development.
- No causal or predictive fraud model is claimed. This is descriptive claims operations analytics.

## Suggested Power BI pages
1. **Overview:** total claims, grant rate, no-grant rate, total claim value.
2. **Category Analysis:** claim count, claim value and outcomes by category.
3. **Review Analysis:** broad reason groups, claim age and high-value claims.

## Reproducibility
Load `claims_investigation_data.csv` into a SQL database table named `claims`, then run the statements in `SQL_Claims_Analytics.sql`.
