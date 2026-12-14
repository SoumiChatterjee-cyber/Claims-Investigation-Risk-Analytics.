-- Claims Investigation & Risk Analytics
-- Source data: sanitised fictional training data in claims_investigation_data.csv
-- Load the CSV into a table named claims.

-- 1. Overall decision KPIs
SELECT
    COUNT(*) AS total_claims,
    SUM(CASE WHEN Final_Decision = 'Grant' THEN 1 ELSE 0 END) AS grant_count,
    SUM(CASE WHEN Final_Decision = 'No Grant' THEN 1 ELSE 0 END) AS no_grant_count,
    ROUND(100.0 * SUM(CASE WHEN Final_Decision = 'Grant' THEN 1 ELSE 0 END) / COUNT(*), 2) AS grant_rate_pct,
    ROUND(AVG(Claim_Amount_INR), 2) AS average_claim_amount_inr
FROM claims;

-- 2. Decision mix by claim category
SELECT
    Claim_Category,
    COUNT(*) AS claim_count,
    SUM(CASE WHEN Final_Decision = 'Grant' THEN 1 ELSE 0 END) AS grant_count,
    SUM(CASE WHEN Final_Decision = 'No Grant' THEN 1 ELSE 0 END) AS no_grant_count,
    ROUND(SUM(Claim_Amount_INR), 2) AS total_claim_value_inr
FROM claims
GROUP BY Claim_Category
ORDER BY claim_count DESC;

-- 3. Claims and value by review reason
SELECT
    Decision_Reason_Group,
    COUNT(*) AS claim_count,
    ROUND(SUM(Claim_Amount_INR), 2) AS claim_value_inr
FROM claims
GROUP BY Decision_Reason_Group
ORDER BY claim_count DESC;

-- 4. Outcome by seller eligibility
SELECT
    Seller_Eligibility,
    Final_Decision,
    COUNT(*) AS claim_count
FROM claims
GROUP BY Seller_Eligibility, Final_Decision
ORDER BY Seller_Eligibility, Final_Decision;

-- 5. Average claim age by decision
SELECT
    Final_Decision,
    ROUND(AVG(Claim_Age_Days), 2) AS average_claim_age_days,
    ROUND(AVG(Claim_Amount_INR), 2) AS average_claim_amount_inr
FROM claims
GROUP BY Final_Decision;

-- 6. High-value claims for review (illustrative threshold)
SELECT Claim_ID, Claim_Category, Claim_Status, Claim_Amount_INR,
       Decision_Reason_Group, Final_Decision
FROM claims
WHERE Claim_Amount_INR >= 1500
ORDER BY Claim_Amount_INR DESC;

-- 7. CTE and window function: rank categories by claim value
WITH category_summary AS (
    SELECT Claim_Category,
           COUNT(*) AS claim_count,
           SUM(Claim_Amount_INR) AS total_claim_value_inr
    FROM claims
    GROUP BY Claim_Category
)
SELECT Claim_Category, claim_count, ROUND(total_claim_value_inr, 2) AS total_claim_value_inr,
       RANK() OVER (ORDER BY total_claim_value_inr DESC) AS value_rank
FROM category_summary
ORDER BY value_rank;
