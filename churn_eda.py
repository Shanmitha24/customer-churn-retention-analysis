"""
Customer Churn & Retention - Exploratory Data Analysis (EDA)
Author: Shanmitha
Description: Cleans raw customer records, handles string-encoded blanks,
             calculates segment churn rates, and evaluates financial impact.
"""

import pandas as pd
import numpy as np

# 1. Load Dataset
df = pd.read_csv("telco_customer_churn.csv")
print(f"Dataset Loaded: {df.shape[0]} rows, {df.shape[1]} columns\n")

# 2. Data Cleaning & Type Conversion
# Handle string-encoded blank spaces in 'TotalCharges'
df['TotalCharges'] = df['TotalCharges'].replace(" ", np.nan)
df['TotalCharges'] = pd.to_numeric(df['TotalCharges'])

# Impute missing TotalCharges where tenure > 0 (MonthlyCharges * tenure)
df['TotalCharges'] = df['TotalCharges'].fillna(df['MonthlyCharges'] * df['tenure'])

# Convert Churn to binary flag (1 = Churned, 0 = Active)
df['Churn_Flag'] = df['Churn'].apply(lambda x: 1 if x == 'Yes' else 0)

# 3. Overall Baseline Metrics
total_customers = len(df)
churned_customers = df['Churn_Flag'].sum()
churn_rate = (churned_customers / total_customers) * 100
total_lost_mrr = df[df['Churn_Flag'] == 1]['MonthlyCharges'].sum()

print("--- BASELINE METRICS ---")
print(f"Total Customers     : {total_customers:,}")
print(f"Total Churned       : {churned_customers:,}")
print(f"Baseline Churn Rate : {churn_rate:.2f}%")
print(f"Monthly Lost MRR    : ${total_lost_mrr:,.2f}")
print(f"Annual Lost Revenue : ${total_lost_mrr * 12:,.2f}\n")

# 4. Churn by Contract Type
print("--- CHURN BY CONTRACT TYPE ---")
contract_summary = df.groupby('Contract').agg(
    total_customers=('customerID', 'count'),
    churn_rate=('Churn_Flag', lambda x: round(x.mean() * 100, 2)),
    monthly_revenue_lost=('MonthlyCharges', lambda x: round(x[df.loc[x.index, 'Churn_Flag'] == 1].sum(), 2))
).reset_index()
print(contract_summary.to_string(index=False), "\n")

# 5. Churn by Tenure Cohort
bins = [0, 12, 24, 48, 72]
labels = ['0-12 Months', '13-24 Months', '25-48 Months', '49-72 Months']
df['Tenure_Cohort'] = pd.cut(df['tenure'], bins=bins, labels=labels, include_lowest=True)

print("--- CHURN BY TENURE COHORT ---")
cohort_summary = df.groupby('Tenure_Cohort', observed=False).agg(
    customer_count=('customerID', 'count'),
    churn_rate=('Churn_Flag', lambda x: round(x.mean() * 100, 2))
).reset_index()
print(cohort_summary.to_string(index=False), "\n")

# 6. Service Impact: Tech Support
print("--- TECH SUPPORT IMPACT ---")
tech_summary = df.groupby('TechSupport').agg(
    customer_count=('customerID', 'count'),
    churn_rate=('Churn_Flag', lambda x: round(x.mean() * 100, 2))
).reset_index()
print(tech_summary.to_string(index=False))
