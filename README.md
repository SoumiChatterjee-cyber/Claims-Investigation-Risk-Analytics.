# Claims Investigation & Risk Analytics

## Project Overview

This project analyses 100 fictional claims using a sanitised, de-identified dataset to demonstrate claims investigation, decision analysis, SQL querying, Excel reporting and interactive business intelligence reporting.

The project focuses on understanding claim outcomes, identifying category-level trends, analysing investigation reasons and monitoring claim ageing.

## Business Objectives

- Analyse Grant and No Grant decision distributions.
- Compare claim volumes and financial values across categories.
- Understand investigation and review-reason patterns.
- Monitor claim ageing across different time ranges.
- Provide an interactive view of claims performance through Power BI.

## Tools & Technologies

- **Power BI Desktop:** Interactive, three-page dashboard and data visualisation.
- **DAX:** KPI measures and calculated columns.
- **Microsoft Excel:** Data review, KPI summaries and analysis.
- **SQL:** Data aggregation, filtering, CASE statements, CTEs and analytical queries.
- **Python:** Dataset preparation and static chart generation.

## Power BI Dashboard

Built an interactive three-page report using Power BI Desktop.

### Page 1 – Overview
- Total Claims
- Granted Claims
- No Grant Claims
- Grant Rate
- Total Claim Value
- Claims by Category
- Grant vs No Grant Distribution
- Claim Value by Category
- Investigation Reason Distribution
- Claim Status Filter

### Page 2 – Category Analysis
- Claim Volume by Category
- Claim Value by Category
- Grant vs No Grant by Category
- Claim Category Slicer
- Claim Value by Decision

### Page 3 – Investigation Analysis
- Claims by Investigation Reason
- Claims by Age Group:
  - 0–15 Days
  - 16–30 Days
  - 31–60 Days
  - 61+ Days

## Dataset Description

The project uses a sanitised dataset containing 100 fictional training claims.

Key fields include:

| Field | Description |
|---|---|
| Claim_ID | Portfolio claim identifier |
| Claim_Category | Generalised claim category |
| Claim_Status | Simplified shipment status |
| Claim_Amount_INR | Claim amount in INR |
| Seller_Eligibility | Eligibility indicator |
| Transaction_Validated | Transaction validation indicator |
| Related_Party_Flag | Related-party indicator |
| Claim_Age_Days | Age of the claim |
| Debit_Age_Days | Debit age |
| Tracking_Age_Days | Tracking age |
| Evidence_Status | Generalised evidence result |
| Decision_Reason_Group | Broad investigation reason |
| Final_Decision | Grant or No Grant outcome |

## Project Files

| File | Description |
|---|---|
| `claims_investigation_data.csv` | Sanitised dataset |
| `SQL_Claims_Analytics.sql` | SQL analysis queries |
| `Claims_Analytics_Excel.xlsx` | Excel analysis workbook |
| `Chart_Decision_Distribution.png` | Decision distribution chart |
| `Chart_Claim_Value_by_Category.png` | Claim value by category |
| `Chart_Review_Reason_Groups.png` | Review reason analysis |
| `README.md` | Project documentation |

**Power BI report:** The native `.pbix` report should be included in this repository once saved and uploaded from Power BI Desktop.

## Key Analytical Outcomes

The sample dataset contains:
- 100 total claims
- 78 Grant decisions
- 22 No Grant decisions
- Approximately ₹1.22 lakh in total claim value

These figures describe this fictional portfolio dataset and should not be interpreted as actual business or fraud performance.

## Important Data & Confidentiality Note

The dataset is a sanitised portfolio extract prepared for demonstration and learning purposes. Original seller and order identifiers have been removed, and category labels and review reasons have been generalised.

No confidential employer records, identifiable customer information or proprietary policy wording are included.

## Limitations

- The dataset contains only 100 fictional claims.
- Analysis is descriptive and does not establish causation.
- No predictive fraud detection model is claimed.
- Results should not be generalised to real-world business operations.

## How to Use

1. Download `claims_investigation_data.csv`.
2. Import the CSV into Power BI Desktop to explore the report.
3. Open `Claims_Analytics_Excel.xlsx` to review the Excel analysis.
4. Load the dataset into a SQL database and execute `SQL_Claims_Analytics.sql` to reproduce the queries.

---

**Project Focus:** Claims Investigation | Risk Analytics | Decision Analysis | SQL | Advanced Excel | Power BI | Data Visualisationhen run the statements in `SQL_Claims_Analytics.sql`.
