# Coach Performance & Incentive Analysis

## Project Overview
This project analyses coach performance, client progress, retention, drop-offs, and incentive payouts for a simulated health-tech business.

The objective is to understand coach-level performance and create insights that can support operational and business decisions.

**Note:** This project uses synthetic sample data and does not contain real customer or company information.

## Tools Used
- MySQL – Data analysis and SQL queries
- Metabase – Interactive dashboard and data visualisation

## Dataset
The project contains five tables:
- `coaches`
- `clients`
- `weight_logs`
- `incentive_rules`
- `incentive_payouts`

## Key Business Metrics
- Total clients
- Active, completed, and dropped clients
- Client drop-off percentage
- Average and total weight loss by coach
- Coach-wise client distribution
- Monthly incentive expenditure
- Coach-wise incentive payouts

## Analysis Performed
- Analysed client distribution across coaches.
- Evaluated weight-loss performance using the latest recorded weight for each client.
- Examined client status and drop-off trends.
- Compared coach-wise incentive payouts.
- Analysed monthly incentive expenditure.
- Ranked coaches based on client count.

## Dashboard Preview

![Coach Performance Dashboard]([dashboard-screenshots/coach-performance-dashboard.webp](https://github.com/Afeera22/coach-performance-incentive-analysis/blob/main/coach-performance-dashboard.webp))

## Project Structure
- `coach_performance_dataset.sql` – Synthetic dataset and database setup
- `sql-queries/` – SQL analysis queries
- `dashboard-screenshots/` – Metabase dashboard screenshots

## Key Takeaway
This project demonstrates how SQL and business intelligence tools can be used to analyse operational performance, monitor client outcomes, and understand incentive expenditure in a health-tech business
