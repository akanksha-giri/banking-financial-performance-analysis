# Banking Financial Performance & Peer Benchmarking — FY2025

## Project Overview

This project examines the FY2025 financial performance of four major Indian private sector banks: HDFC Bank, ICICI Bank, Axis Bank and Kotak Mahindra Bank.

The objective was to evaluate their relative performance across profitability, operating efficiency, asset quality, funding mix and capital adequacy using publicly reported financial information.

The analysis was conducted using PostgreSQL and SQL, with supporting financial calculations and reporting in Excel.

## Business Objective

The project addresses the following question:

**How do the four banks compare in financial performance, operational efficiency, asset quality and capital strength, and what do these differences indicate about their respective financial positions?**

The analysis focuses on identifying performance differences rather than declaring a single bank the best overall.

## Tools & Technologies

- **PostgreSQL:** Database creation, data storage and financial analysis.
- **SQL:** Aggregations, calculations, ratios, ranking and peer comparison.
- **Microsoft Excel:** Financial data organisation, KPI calculations and benchmarking.
- **Tableau:** Interactive dashboard development (in progress).

## Dataset

The dataset contains FY2025 financial observations for four banks across 18 financial metrics, representing 72 observations.

The metrics cover:

- Net Interest Income (NII)
- Other Income and Operating Income
- Operating Expenses
- Pre-Provision Operating Profit (PPP)
- Provisions and Profit After Tax (PAT)
- Return on Assets (ROA) and Return on Equity (ROE)
- Net Interest Margin (NIM)
- Gross and Net Non-Performing Assets (NPA)
- CASA Ratio and Credit-Deposit Ratio
- Tier 1 Capital Ratio
- Risk-Weighted Assets (RWA)

Financial figures and ratios were compiled from the banks' FY2025 annual reports and related official financial disclosures.

## Analytical Scope

The SQL analysis examines:

1. Net Interest Income and profitability.
2. Operating efficiency and cost-to-income ratio.
3. Pre-provision operating profit and provisions.
4. Return on Assets and Return on Equity.
5. Net Interest Margin.
6. CASA ratio and funding composition.
7. Gross and Net NPA ratios.
8. Credit-Deposit Ratio.
9. Tier 1 Capital Ratio and Risk-Weighted Assets.
10. Peer benchmarking across key financial indicators.

## Key Findings

- **ICICI Bank** recorded the highest ROA (2.23%) and ROE (16.17%) among the four banks.
- **Kotak Mahindra Bank** reported the highest NIM (4.96%), CASA ratio (43.34%) and Tier 1 Capital Ratio (21.10%).
- **HDFC Bank** had the highest Net Interest Income (₹1,22,670.10 crore), reflecting its scale of operations.
- **Axis Bank** recorded the lowest Gross NPA (1.28%) and Net NPA (0.33%) ratios in the dataset.
- Operating efficiency varied across the banks, with ICICI Bank recording the lowest cost-to-income ratio (38.64%).

The findings indicate that performance varies by financial dimension, with no single bank leading across all indicators.

## Methodology & Limitations

- Financial observations relate to FY2025.
- ROA and ROE were calculated using closing total assets and closing shareholders' equity, respectively, rather than average balances.
- Reported ratios such as NIM, NPA and Tier 1 Capital Ratio were used as disclosed in the source data.
- The comparison covers four banks and one financial year; findings should not be interpreted as a complete assessment of the Indian banking sector.
- Relationships observed between indicators are descriptive and do not establish causation.

## Project Files

- `01_database_setup.sql` — Database and table creation, including data loading.
- `2_financial_analysis.sql` — Financial analysis and peer comparison queries.
- `Banking_Financial_Performance_Peer_Benchmarking_FY2025_Akanksha_giri.pdf` — Detailed financial benchmarking report.

## Sources

The analysis uses publicly available FY2025 annual reports and financial disclosures from:

- HDFC Bank
- ICICI Bank
- Axis Bank
- Kotak Mahindra Bank

Official source links and relevant report page references are documented in the project report.

## Project Status

**SQL analysis and financial benchmarking report completed. Tableau dashboard development in progress.**
