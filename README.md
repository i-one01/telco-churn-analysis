# Telco Customer Churn Analysis (SQL + Dashboard)

Analysis of why customers leave a telecom company, and which customers are at risk.

**Dashboard:** <paste your Tableau Public / Looker Studio link here>

![Dashboard](screenshots/dashboard.png)

## Business question
Why do customers leave (churn), and what can the company do to keep them?

## Dataset
[Telco Customer Churn (Kaggle)](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) - 7,043 customers, 21 columns (contract, payment method, internet service, monthly charges, churn).

## Tools
- SQL (SQLite, DB Browser for SQLite)
- Tableau Public / Looker Studio / Power BI (dashboard)
- Git and GitHub

## What I did
1. Imported the CSV into SQLite and checked the data quality (empty `TotalCharges`, duplicates).
2. Calculated the main KPIs: total customers, churn rate, average monthly charge.
3. Compared churn by contract, payment method, internet service, tenure and senior citizens with SQL (`GROUP BY`, `CASE`).
4. Built a one-page dashboard.

All queries are in [`queries.sql`](queries.sql).

## Key insights
> Replace these with YOUR results from the queries.

1. **Contract type:** <Example: month-to-month customers churn much more than 1-2 year contracts.>
2. **Tenure:** <Example: most customers leave in the first 12 months.>
3. **Payment method:** <Example: electronic check users churn more than other users.>
4. **Internet service:** <Example: fiber optic customers have a higher churn rate.>

## Recommendations
1. <Example: offer a discount for moving to a longer contract.>
2. <Example: give special support to new customers in the first year.>
3. <Example: encourage automatic payments with a small bonus.>

## Project structure
```
telco-churn-analysis/
├── data/telco.csv
├── queries.sql
├── screenshots/dashboard.png
├── .gitignore
└── README.md
```

## How to repeat
1. Download the dataset from Kaggle and save it to `data/telco.csv`.
2. Import it into SQLite as the table `customers`.
3. Run the queries from `queries.sql`.

## Author
<Your name> - <LinkedIn link>
