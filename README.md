# Customer Churn and Retention Analysis
An End-to-End Business Case Study: Identifying Churn Drivers and Protecting $300K+ in Annual Recurring Revenue (ARR).

**Author:** Shanmitha  
**Tools Used:** SQL (PostgreSQL), Python / Pandas, Data Modeling, Business Intelligence  
**Dataset:** Telecom Customer Churn (7,043 Customer Records)

---

## 1. Executive Summary
The business experienced an annualized churn rate of **26.54%**, resulting in **$137,300 in lost Monthly Recurring Revenue (MRR)** (~$1.64M annualized loss). 

The goal of this case study is to analyze customer tenure, contract types, service subscriptions, and billing methods to uncover the root causes of churn. Using cohort segmentation and risk modeling, this analysis proposes targeted retention strategies designed to **reduce overall churn by 5 percentage points, safeguarding over $309,000 in Annual Recurring Revenue (ARR)**.

---

## 2. Core KPIs and Baseline Metrics
* **Total Customer Base:** 7,043 accounts
* **Total Churned Accounts:** 1,869 accounts
* **Baseline Churn Rate:** **26.54%** (Healthy industry benchmark: 10–15%)
* **Monthly Revenue at Risk (Lost MRR):** **$137,300 / month**
* **Annualized Revenue Loss:** **$1,647,600 / year**

---

## 3. Key Findings and Root Cause Analysis

### A. Contract Type Exposure
* **Month-to-Month:** **42.71% churn rate** | Lost MRR: **$122,852/mo** (>88% of total losses).
* **One-Year Contract:** **11.27% churn rate**.
* **Two-Year Contract:** **2.83% churn rate**.
* **Finding:** Customers with no long-term commitment cancel at 15 times the rate of multi-year contract holders.

### B. The Onboarding Cliff (Tenure 0–12 Months)
* **0 to 12 Months:** **47.4% churn rate** (Nearly half of all new customers leave in Year 1).
* **49 to 72 Months:** **6.6% churn rate** (Long-term customers demonstrate high organic loyalty).
* **Finding:** Customer retention effort must be front-loaded in the first 90 to 180 days of onboarding.

### C. Technical Support Impact
* Customers **without Tech Support** churn at **41.6%**, compared to only **15.2%** for customers with support.
* **Finding:** Unresolved technical friction drives rapid cancellation.

### D. Billing Friction in Payment Methods
* **Electronic Check:** Churn rate is **45.3%**.
* **Credit Card / Bank Auto-Pay:** Churn rate is **~15%**.
* **Finding:** Manual payment friction and uncollected failed payments account for significant involuntary churn.

---

## 4. Strategic Recommendations and Financial Impact

| Strategic Initiative | Target Audience | Proposed Action | Financial Impact |
| :--- | :--- | :--- | :--- |
| **Annual Contract Migration** | Month-to-Month Users | Offer a $10/mo discount or 1 month free upon switching to a 1-year contract. | Increases Customer Lifetime Value (LTV) from $240 to $840 per customer. |
| **Early Onboarding Intervention** | 0 to 12 Month Cohort | Automated 14-day and 30-day proactive health check-ins and onboarding guides. | Projected to reduce early churn by 10–15%. |
| **Auto-Pay Incentive Program** | Electronic Check Users | One-time $10 account credit for enrolling in Auto-Pay (Bank/Card). | Eliminates manual payment friction and failed transactions. |
| **Tech Support Bundling** | Base Internet Plans | Bundle entry-level Tech Support directly into base tiers rather than paid add-ons. | Increases product stickiness and reduces support-related churn. |

---

## 5. Projected Business ROI
* **Target:** Reduce overall churn rate from **26.54% down to 21.54%** (-5%).
* **Annual Savings Calculation:**
  $$\text{Annual Savings} = \$1,647,600 \times \left( \frac{5\%}{26.54\%} \right) \approx \mathbf{\$309,000 \text{ ARR Retained}}$$

---

## 6. Repository Structure
```text
├── telco_customer_churn.csv   <-- Cleaned raw dataset
├── churn_analysis.sql         <-- Production SQL queries (CTEs, Risk Scoring, Cohorts)
└── README.md                  <-- Project documentation & strategic business report
