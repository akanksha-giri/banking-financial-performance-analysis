-- =====================================================
-- ANALYSIS 1: NET INTEREST INCOME
-- =====================================================

-- Business Question:
-- Which bank generated the highest Net Interest Income
-- (NII) in FY2025?
SELECT
    b.bank_name,
    bf.metric_value AS net_interest_income
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Net Interest Income (NII)'
    AND bf.fiscal_year = 2025
ORDER BY bf.metric_value DESC;
-- Finding:
-- HDFC Bank recorded the highest Net Interest Income (NII)
-- among the four banks in FY2025, at ₹1,22,670.10 crore.
--
-- Interpretation:
-- HDFC Bank's higher NII indicates a larger contribution
-- from its interest-earning activities compared with the
-- other banks. However, NII alone does not establish
-- superior profitability or operating efficiency.

-- =====================================================
-- ANALYSIS 2: OPERATING EXPENSE RATIO
-- =====================================================

-- Business Question:
-- Which bank has the highest Operating Expense Ratio
-- in FY2025?

SELECT
    b.bank_name,
    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'Operating Expenses'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Total Operating Income'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS operating_expense_ratio
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name IN (
    'Operating Expenses',
    'Total Operating Income'
)
AND bf.fiscal_year = 2025
GROUP BY b.bank_name
ORDER BY operating_expense_ratio DESC;
-- Finding:
-- Axis Bank recorded the highest Operating Expense Ratio
-- at 47.11%, while ICICI Bank recorded the lowest at 38.64%.
--
-- Interpretation:
-- ICICI Bank demonstrates relatively better operating
-- cost efficiency, with a smaller proportion of operating
-- income consumed by operating expenses. Axis Bank has
-- a comparatively higher operating cost burden.

-- =====================================================
-- ANALYSIS 3: PRE-PROVISION PROFIT (PPP)
-- =====================================================

-- Business Question:
-- Which bank generated the highest Pre-Provision Profit
-- (PPP) in FY2025?

SELECT
    b.bank_name,
    bf.metric_value AS pre_provision_profit
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Pre-Provision Profit (PPP)'
    AND bf.fiscal_year = 2025
ORDER BY bf.metric_value DESC;
-- Finding:
-- HDFC Bank generated the highest Pre-Provision Profit
-- (PPP) among the four banks in FY2025, at ₹1,00,127.50 crore.
--
-- Interpretation:
-- HDFC Bank also recorded the highest NII, suggesting
-- that its larger interest income base contributes to
-- stronger absolute operating profitability.
-- However, its OER was higher than ICICI Bank's,
-- indicating that the highest PPP does not necessarily
-- correspond to the best operating cost efficiency.

-- =====================================================
-- ANALYSIS 4: PROVISIONS AND CONTINGENCIES
-- =====================================================

-- Business Question:
-- Which bank recorded the highest provisions and
-- contingencies in FY2025, and what proportion of its
-- Pre-Provision Profit was consumed by provisions?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'Provisions & Contingencies'
        THEN bf.metric_value
    END) AS provisions,

    MAX(CASE
        WHEN m.metric_name = 'Pre-Provision Profit (PPP)'
        THEN bf.metric_value
    END) AS pre_provision_profit,

    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'Provisions & Contingencies'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Pre-Provision Profit (PPP)'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS provision_to_ppp_ratio

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Provisions & Contingencies',
    'Pre-Provision Profit (PPP)'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY provisions DESC;
-- Finding:
-- HDFC Bank recorded the highest provisions and
-- contingencies at ₹32,780.13 crore and the highest
-- provision-to-PPP ratio at 32.74%.
-- ICICI Bank recorded the lowest ratio at 6.96%.
--
-- Interpretation:
-- A larger proportion of HDFC Bank's Pre-Provision Profit
-- was absorbed by provisions compared with its peers.
-- ICICI Bank had the lowest provision burden relative
-- to PPP. Further asset-quality analysis is required
-- before drawing conclusions about credit risk.

-- =====================================================
-- ANALYSIS 5: NET PROFIT (PAT)
-- =====================================================

-- Business Question:
-- Which bank generated the highest Net Profit (PAT)
-- in FY2025?

SELECT
    b.bank_name,
    bf.metric_value AS net_profit
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Net Profit (PAT)'
    AND bf.fiscal_year = 2025
ORDER BY bf.metric_value DESC;

-- Finding:
-- HDFC Bank generated the highest Net Profit (PAT)
-- among the four banks in FY2025.

-- Interpretation:
-- HDFC Bank maintained its lead in bottom-line
-- profitability, consistent with its highest NII
-- and Pre-Provision Profit among the peer banks.

-- =====================================================
-- ANALYSIS 6: RETURN ON ASSETS (ROA)
-- =====================================================

-- Business Question:
-- Which bank generated the highest return on its
-- total assets in FY2025?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'Net Profit (PAT)'
        THEN bf.metric_value
    END) AS net_profit,

    MAX(CASE
        WHEN m.metric_name = 'Total Assets'
        THEN bf.metric_value
    END) AS total_assets,

    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'Net Profit (PAT)'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Total Assets'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS roa_percentage

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Net Profit (PAT)',
    'Total Assets'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY roa_percentage DESC;
-- Finding:
-- ICICI Bank recorded the highest ROA at 2.23%,
-- followed by Kotak Mahindra Bank at 1.87%,
-- HDFC Bank at 1.72%, and Axis Bank at 1.64%.

-- Interpretation:
-- Despite having the highest absolute Net Profit,
-- HDFC Bank ranked third in ROA. ICICI Bank generated
-- a higher return relative to its closing asset base,
-- indicating stronger asset profitability under this
-- calculation methodology.

-- Note:
-- ROA is calculated using FY2025 Net Profit divided
-- by FY2025 closing Total Assets. Average Total Assets
-- were not used.

-- =====================================================
-- ANALYSIS 7: RETURN ON EQUITY (ROE)
-- =====================================================

-- Business Question:
-- Which bank generated the highest return on
-- shareholders' equity in FY2025?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'Net Profit (PAT)'
        THEN bf.metric_value
    END) AS net_profit,

    MAX(CASE
        WHEN m.metric_name = 'Shareholders Equity'
        THEN bf.metric_value
    END) AS shareholders_equity,

    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'Net Profit (PAT)'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Shareholders Equity'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS roe_percentage

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Net Profit (PAT)',
    'Shareholders Equity'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY roe_percentage DESC;
-- Finding:
-- ICICI Bank recorded the highest ROE at 16.17%,
-- followed by Axis Bank at 14.77%, HDFC Bank at
-- 13.43%, and Kotak Mahindra Bank at 10.45%.

-- Interpretation:
-- ICICI Bank generated the highest return relative
-- to its shareholders' equity, despite having lower
-- absolute Net Profit than HDFC Bank.
-- HDFC Bank's higher absolute earnings did not
-- translate into the highest return on equity.

-- Note:
-- ROE is calculated using FY2025 Net Profit divided
-- by FY2025 closing Shareholders' Equity.


-- Add Net Interest Margin to the metrics table

INSERT INTO metrics (
    metric_name,
    category,
    unit
)
VALUES (
    'Net Interest Margin (NIM)',
    'Profitability Ratios',
    'Percentage'
);
-- Retrieve the metric ID for NIM

SELECT
    metric_id,
    metric_name,
    category,
    unit
FROM metrics
WHERE metric_name = 'Net Interest Margin (NIM)';

-- Insert FY2025 reported NIM values

INSERT INTO bank_financials (
    bank_id,
    metric_id,
    fiscal_year,
    metric_value
)
VALUES
    (1, 18, 2025, 0.0348),
    (3, 18, 2025, 0.0432),
    (4, 18, 2025, 0.0398),
    (5, 18, 2025, 0.0496);

-- =====================================================
-- ANALYSIS 8: NET INTEREST MARGIN (NIM)
-- =====================================================

-- Business Question:
-- Which bank reported the highest Net Interest Margin
-- (NIM) in FY2025?

SELECT
    b.bank_name,
    ROUND(bf.metric_value * 100, 2) AS nim_percentage
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Net Interest Margin (NIM)'
    AND bf.fiscal_year = 2025
ORDER BY nim_percentage DESC;
-- Finding:
-- Kotak Mahindra Bank reported the highest NIM at 4.96%,
-- followed by ICICI Bank at 4.32%, Axis Bank at 3.98%,
-- and HDFC Bank at 3.48%.

-- Interpretation:
-- Kotak Mahindra Bank reported the highest net interest
-- margin among the four banks, indicating a higher
-- net interest income relative to its average
-- interest-earning assets, as reported by the bank.

-- Note:
-- NIM values are sourced from the banks' FY2025 reports
-- and stored as decimal ratios in the database.

-- =====================================================
-- ANALYSIS 9: CASA RATIO
-- =====================================================

-- Business Question:
-- Which bank had the highest CASA ratio in FY2025?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'CASA Deposits'
        THEN bf.metric_value
    END) AS casa_deposits,

    MAX(CASE
        WHEN m.metric_name = 'Total Deposits'
        THEN bf.metric_value
    END) AS total_deposits,

    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'CASA Deposits'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Total Deposits'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS casa_ratio

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'CASA Deposits',
    'Total Deposits'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY casa_ratio DESC;

-- Finding:
-- Kotak Mahindra Bank recorded the highest CASA ratio
-- at 43.34%, followed by ICICI Bank at 41.84%,
-- Axis Bank at 40.77%, and HDFC Bank at 34.80%.

-- Interpretation:
-- Kotak Mahindra Bank has the highest proportion of
-- current and savings account deposits in its total
-- deposit base. This indicates a relatively favourable
-- deposit composition, which may support lower funding
-- costs.

-- HDFC Bank recorded the lowest CASA ratio at 34.80%.
-- A higher CASA ratio does not automatically establish
-- a lower actual cost of funds.

-- =====================================================
-- ANALYSIS 10: GROSS NPA RATIO
-- =====================================================

-- Business Question:
-- Which bank recorded the highest Gross NPA Ratio
-- in FY2025?

SELECT
    b.bank_name,
    ROUND(bf.metric_value * 100, 2) AS gross_npa_percentage
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Gross NPA Ratio'
    AND bf.fiscal_year = 2025
ORDER BY gross_npa_percentage DESC;
-- Finding:
-- ICICI Bank recorded the highest Gross NPA Ratio
-- at 1.73%, while Axis Bank recorded the lowest
-- at 1.28%.

-- Interpretation:
-- ICICI Bank has the highest proportion of gross
-- non-performing assets relative to its advances
-- among the four banks.
-- Axis Bank recorded the lowest ratio, indicating
-- relatively stronger asset quality based on this metric.

-- =====================================================
-- ANALYSIS 11: NET NPA RATIO
-- =====================================================

-- Business Question:
-- Which bank recorded the highest Net NPA Ratio
-- in FY2025?

SELECT
    b.bank_name,
    ROUND(bf.metric_value * 100, 2) AS net_npa_percentage
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Net NPA Ratio'
    AND bf.fiscal_year = 2025
ORDER BY net_npa_percentage DESC;
-- Finding:
-- HDFC Bank recorded the highest Net NPA Ratio at 0.43%,
-- while Axis Bank recorded the lowest at 0.33%.

-- Interpretation:
-- HDFC Bank had the highest residual NPA ratio after
-- accounting for provisions, while Axis Bank had the
-- lowest. Axis Bank therefore showed relatively stronger
-- asset quality based on this metric.

-- =====================================================
-- ANALYSIS 12: CREDIT-DEPOSIT RATIO
-- =====================================================

-- Business Question:
-- Which bank had the highest Credit-Deposit Ratio
-- in FY2025?

-- =====================================================
-- ANALYSIS 12: CREDIT-DEPOSIT RATIO
-- =====================================================

-- Business Question:
-- Which bank had the highest Credit-Deposit Ratio
-- in FY2025?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'Net Advances (Loans)'
        THEN bf.metric_value
    END) AS net_advances,

    MAX(CASE
        WHEN m.metric_name = 'Total Deposits'
        THEN bf.metric_value
    END) AS total_deposits,

    ROUND(
        (
            MAX(CASE
                WHEN m.metric_name = 'Net Advances (Loans)'
                THEN bf.metric_value
            END)
            /
            MAX(CASE
                WHEN m.metric_name = 'Total Deposits'
                THEN bf.metric_value
            END)
        ) * 100,
        2
    ) AS credit_deposit_ratio

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Net Advances (Loans)',
    'Total Deposits'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY credit_deposit_ratio DESC;
-- Finding:
-- HDFC Bank recorded the highest Credit-Deposit Ratio
-- at 96.50%, while ICICI Bank recorded the lowest
-- at 83.32%.

-- Interpretation:
-- HDFC Bank deployed a higher proportion of its
-- deposit base into advances compared with its peers.
-- This indicates greater lending intensity relative
-- to deposits. However, a high CD ratio may also
-- indicate tighter liquidity headroom and should be
-- assessed alongside the bank's funding and liquidity
-- position.

-- =====================================================
-- ANALYSIS 13: TIER 1 CAPITAL RATIO
-- =====================================================

-- Business Question:
-- Which bank had the highest Tier 1 Capital Ratio
-- in FY2025?

SELECT
    b.bank_name,
    ROUND(bf.metric_value * 100, 2) AS tier_1_capital_ratio
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Tier 1 Capital Ratio'
    AND bf.fiscal_year = 2025
ORDER BY tier_1_capital_ratio DESC;
-- Finding:
-- Kotak Mahindra Bank recorded the highest Tier 1
-- Capital Ratio at 21.10%, followed by HDFC Bank
-- at 17.69%, ICICI Bank at 15.94%, and Axis Bank
-- at 15.07%.

-- Interpretation:
-- Kotak Mahindra Bank has the largest Tier 1 capital
-- buffer relative to its risk-weighted assets among
-- the four banks. This indicates a stronger capital
-- position based on this measure.

-- =====================================================
-- ANALYSIS 14: RISK-WEIGHTED ASSETS (RWA)
-- =====================================================

-- Business Question:
-- Which bank had the highest Risk-Weighted Assets
-- (RWA) in FY2025?

SELECT
    b.bank_name,
    bf.metric_value AS risk_weighted_assets
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE m.metric_name = 'Risk-Weighted Assets (RWA)'
    AND bf.fiscal_year = 2025
ORDER BY risk_weighted_assets DESC;
-- Finding:
-- HDFC Bank recorded the highest Risk-Weighted Assets
-- at ₹26,60,003.89 crore, while Kotak Mahindra Bank
-- recorded the lowest at ₹5,19,614.54 crore.

-- Interpretation:
-- HDFC Bank carries the largest risk-weighted exposure
-- among the four banks, reflecting its larger scale.
-- Higher RWA does not automatically indicate weaker
-- asset quality or greater financial distress.

-- =====================================================
-- ANALYSIS 15: PROFIT AFTER PROVISIONS
-- =====================================================

-- Business Question:
-- How much Pre-Provision Profit remains after deducting
-- provisions, and which bank retains the highest amount?

SELECT
    b.bank_name,

    MAX(CASE
        WHEN m.metric_name = 'Pre-Provision Profit (PPP)'
        THEN bf.metric_value
    END) AS pre_provision_profit,

    MAX(CASE
        WHEN m.metric_name = 'Provisions & Contingencies'
        THEN bf.metric_value
    END) AS provisions,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Pre-Provision Profit (PPP)'
            THEN bf.metric_value
        END)
        -
        MAX(CASE
            WHEN m.metric_name = 'Provisions & Contingencies'
            THEN bf.metric_value
        END),
        2
    ) AS profit_after_provisions

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Pre-Provision Profit (PPP)',
    'Provisions & Contingencies'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY profit_after_provisions DESC;
-- Finding:
-- HDFC Bank retained the highest profit after provisions
-- at ₹67,347.37 crore, followed by ICICI Bank at
-- ₹62,616.70 crore.

-- Interpretation:
-- Although HDFC Bank generated the highest PPP,
-- it also recorded substantially higher provisions.
-- ICICI Bank retained a comparable amount of profit
-- after provisions despite having lower PPP, reflecting
-- its comparatively smaller provision burden.

-- Note:
-- Profit after provisions is not equivalent to Net Profit
-- (PAT), as taxes and other items are not deducted here.

-- =====================================================
-- ANALYSIS 16: CASA RATIO VS NET INTEREST MARGIN
-- =====================================================

-- Business Question:
-- Do banks with higher CASA ratios also report
-- higher Net Interest Margins (NIM) in FY2025?

SELECT
    b.bank_name,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'CASA Deposits'
            THEN bf.metric_value
        END)
        /
        MAX(CASE
            WHEN m.metric_name = 'Total Deposits'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS casa_ratio,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net Interest Margin (NIM)'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS nim_percentage

FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'CASA Deposits',
    'Total Deposits',
    'Net Interest Margin (NIM)'
)
AND bf.fiscal_year = 2025

GROUP BY b.bank_name
ORDER BY casa_ratio DESC;
-- FINDING:
-- Kotak Mahindra Bank has the highest CASA ratio (43.34%)
-- and the highest NIM (4.96%), while HDFC Bank has the
-- lowest CASA ratio (34.80%) and the lowest NIM (3.48%).
--
-- Across these four banks, the ranking of CASA ratio
-- matches the ranking of NIM.
--
-- INTERPRETATION:
-- The data shows a positive association between CASA ratio
-- and NIM in this FY2025 sample. However, four observations
-- are insufficient to establish causation. Loan yields,
-- funding costs and asset mix may also influence NIM.

-- =====================================================
-- ANALYSIS 17: OVERALL BANK PEER COMPARISON
-- =====================================================

-- BUSINESS QUESTION:
-- How do the four banks compare across scale,
-- profitability, operating efficiency, asset quality
-- and capital adequacy in FY2025?

SELECT
    b.bank_name,

    -- SCALE
    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net Interest Income (NII)'
            THEN bf.metric_value
        END), 2
    ) AS net_interest_income,

    -- OPERATING EFFICIENCY
    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Operating Expenses'
            THEN bf.metric_value
        END)
        /
        MAX(CASE
            WHEN m.metric_name = 'Total Operating Income'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS operating_expense_ratio,

    -- PROFITABILITY
    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net Profit (PAT)'
            THEN bf.metric_value
        END)
        /
        MAX(CASE
            WHEN m.metric_name = 'Total Assets'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS roa,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net Profit (PAT)'
            THEN bf.metric_value
        END)
        /
        MAX(CASE
            WHEN m.metric_name = 'Shareholders Equity'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS roe,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net Interest Margin (NIM)'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS nim,

    -- ASSET QUALITY
    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Gross NPA Ratio'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS gross_npa_ratio,

    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Net NPA Ratio'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS net_npa_ratio,

    -- CAPITAL ADEQUACY
    ROUND(
        MAX(CASE
            WHEN m.metric_name = 'Tier 1 Capital Ratio'
            THEN bf.metric_value
        END) * 100,
        2
    ) AS tier1_capital_ratio

FROM bank_financials bf

JOIN banks b
    ON bf.bank_id = b.bank_id

JOIN metrics m
    ON bf.metric_id = m.metric_id

WHERE m.metric_name IN (
    'Net Interest Income (NII)',
    'Operating Expenses',
    'Total Operating Income',
    'Net Profit (PAT)',
    'Total Assets',
    'Shareholders Equity',
    'Net Interest Margin (NIM)',
    'Gross NPA Ratio',
    'Net NPA Ratio',
    'Tier 1 Capital Ratio'
)

AND bf.fiscal_year = 2025

GROUP BY b.bank_name

ORDER BY roa DESC;

-- OVERALL PEER COMPARISON: KEY FINDINGS
--
-- 1. ICICI Bank leads in ROA, ROE and operating
--    expense efficiency among the four banks.
--
-- 2. Kotak Mahindra Bank records the highest NIM,
--    CASA ratio and Tier 1 Capital Ratio.
--
-- 3. HDFC Bank has the highest NII and PAT in
--    absolute terms, reflecting its larger scale.
--
-- 4. Axis Bank reports the lowest Gross NPA and
--    Net NPA ratios, but the highest operating
--    expense ratio.
--
-- 5. No single bank leads across all performance
--    dimensions. Each bank demonstrates different
--    strengths and areas requiring attention.
--
-- CONCLUSION:
-- ICICI demonstrates stronger relative profitability
-- and operating efficiency, Kotak shows stronger
-- NIM and capital adequacy, HDFC leads in scale,
-- and Axis reports the lowest NPA ratios.
--
-- These findings are based on FY2025 data for
-- four banks and should not be treated as a complete
-- assessment of their financial health.