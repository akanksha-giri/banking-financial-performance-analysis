
CREATE TABLE banks (
    bank_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    bank_name VARCHAR(100) NOT NULL UNIQUE
);
select * from banks;
INSERT INTO banks (bank_name)
VALUES
    ('ICICI Bank'),
    ('Axis Bank'),
    ('Kotak Mahindra Bank');

CREATE TABLE metrics (
    metric_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    metric_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    unit VARCHAR(30) NOT NULL
);

INSERT INTO metrics (metric_name, category, unit)
VALUES
    ('Net Interest Income (NII)', 'Income Statement', '₹ Crore'),
    ('other Income', 'Income Statement', '₹ Crore'),
    ('Total Operating Income', 'Income Statement', '₹ Crore'),
    ('Operating Expenses', 'Income Statement', '₹ Crore'),
    ('Pre-Provision Profit (PPP)', 'Income Statement', '₹ Crore'),
    ('Provisions & Contingencies', 'Income Statement', '₹ Crore'),
    ('Net Profit (PAT)', 'Income Statement', '₹ Crore'),

    ('Total Assets', 'Balance Sheet', '₹ Crore'),
    ('Net Advances (Loans)', 'Balance Sheet', '₹ Crore'),
    ('Total Deposits', 'Balance Sheet', '₹ Crore'),
    ('CASA Deposits', 'Balance Sheet', '₹ Crore'),
    ('Shareholders Equity', 'Balance Sheet', '₹ Crore'),
    ('Gross NPA Ratio', 'Balance Sheet', 'Percentage'),
    ('Net NPA Ratio', 'Balance Sheet', 'Percentage'),

    ('Number of Branches', 'Other Inputs', 'Count'),
    ('Risk-Weighted Assets (RWA)', 'Other Inputs', '₹ Crore'),
    ('Tier 1 Capital Ratio', 'Other Inputs', 'Percentage');
select * from metrics;

CREATE TABLE bank_financials (
    financial_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    bank_id INT NOT NULL REFERENCES banks(bank_id),
    metric_id INT NOT NULL REFERENCES metrics(metric_id),
    fiscal_year INT NOT NULL,
    metric_value NUMERIC(20,4) NOT NULL,

    UNIQUE (bank_id, metric_id, fiscal_year)
);

-- 1. Inspect the banks table
SELECT * FROM banks;

-- 2. Inspect the metrics table
SELECT * FROM metrics;

-- 3. Inspect the bank_financials table
SELECT * FROM bank_financials;
SELECT
    'BANK' AS record_type,
    bank_id AS record_id,
    bank_name AS record_name
FROM banks

UNION ALL

SELECT
    'METRIC',
    metric_id,
    metric_name
FROM metrics

ORDER BY record_type, record_id;
SELECT
    metric_id,
    metric_name,
    category,
    unit
FROM metrics
ORDER BY metric_id;

INSERT INTO bank_financials
    (bank_id, metric_id, fiscal_year, metric_value)
VALUES
    (1, 1, 2025, 122670.10),
    (3, 1, 2025, 81165.00),
    (4, 1, 2025, 54348.00),
    (5, 1, 2025, 28342.00);
SELECT
    b.bank_name,
    m.metric_name,
    bf.fiscal_year,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id;

INSERT INTO bank_financials
    (bank_id, metric_id, fiscal_year, metric_value)
VALUES
    (1, 2, 2025, 45632.28),
    (3, 2, 2025, 28506.70),
    (4, 2, 2025, 25257.00),
    (5, 2, 2025, 14961.13);

INSERT INTO bank_financials
    (bank_id, metric_id, fiscal_year, metric_value)
VALUES
    -- Total Operating Income (Metric ID 3)
    (1, 3, 2025, 168302.38),
    (3, 3, 2025, 109671.70),
    (4, 3, 2025, 79605.00),
    (5, 3, 2025, 43303.13),

    -- Operating Expenses (Metric ID 4)
    (1, 4, 2025, 68174.88),
    (3, 4, 2025, 42372.00),
    (4, 4, 2025, 37500.00),
    (5, 4, 2025, 18776.44),

    -- Pre-Provision Profit (Metric ID 5)
    (1, 5, 2025, 100127.50),
    (3, 5, 2025, 67299.70),
    (4, 5, 2025, 42105.00),
    (5, 5, 2025, 24526.69),

    -- Provisions & Contingencies (Metric ID 6)
    (1, 6, 2025, 32780.1307),
    (3, 6, 2025, 4683.00),
    (4, 6, 2025, 7759.00),
    (5, 6, 2025, 2942.36),

    -- Net Profit (Metric ID 7)
    (1, 7, 2025, 67347.3581),
    (3, 7, 2025, 47227.00),
    (4, 7, 2025, 26373.00),
    (5, 7, 2025, 16450.08);

INSERT INTO bank_financials
    (bank_id, metric_id, fiscal_year, metric_value)
VALUES
    -- Total Assets (Metric ID 8)
    (1, 8, 2025, 3910199),
    (3, 8, 2025, 2118240),
    (4, 8, 2025, 1609930),
    (5, 8, 2025, 879774),

    -- Net Advances (Metric ID 9)
    (1, 9, 2025, 2619609),
    (3, 9, 2025, 1341766),
    (4, 9, 2025, 1040811),
    (5, 9, 2025, 426909.2),

    -- Total Deposits (Metric ID 10)
    (1, 10, 2025, 2714714.9),
    (3, 10, 2025, 1610348),
    (4, 10, 2025, 1172952),
    (5, 10, 2025, 494707),

    -- CASA Deposits (Metric ID 11)
    (1, 11, 2025, 944600),
    (3, 11, 2025, 673729),
    (4, 11, 2025, 478188),
    (5, 11, 2025, 214415.89),

    -- Shareholders Equity (Metric ID 12)
    (1, 12, 2025, 501424.6),
    (3, 12, 2025, 292076),
    (4, 12, 2025, 178617),
    (5, 12, 2025, 157395),

    -- Gross NPA Ratio (Metric ID 13)
    (1, 13, 2025, 0.0133),
    (3, 13, 2025, 0.0173),
    (4, 13, 2025, 0.0128),
    (5, 13, 2025, 0.014),

    -- Net NPA Ratio (Metric ID 14)
    (1, 14, 2025, 0.0043),
    (3, 14, 2025, 0.0039),
    (4, 14, 2025, 0.0033),
    (5, 14, 2025, 0.004);

INSERT INTO bank_financials
    (bank_id, metric_id, fiscal_year, metric_value)
VALUES
    -- Number of Branches (Metric ID 15)
    (1, 15, 2025, 9455),
    (3, 15, 2025, 6983),
    (4, 15, 2025, 5879),
    (5, 15, 2025, 2148),

    -- Risk-Weighted Assets (Metric ID 16)
    (1, 16, 2025, 2660003.89),
    (3, 16, 2025, 1611104.40),
    (4, 16, 2025, 1154074.65),
    (5, 16, 2025, 519614.54),

    -- Tier 1 Capital Ratio (Metric ID 17)
    (1, 17, 2025, 0.1769),
    (3, 17, 2025, 0.1594),
    (4, 17, 2025, 0.1507),
    (5, 17, 2025, 0.211);


SELECT
    m.metric_id,
    m.metric_name,
    COUNT(*) AS total_records
FROM bank_financials bf
JOIN metrics m
    ON bf.metric_id = m.metric_id
GROUP BY
    m.metric_id,
    m.metric_name
ORDER BY
    m.metric_id ASC;

SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'HDFC Bank'
    AND m.category = 'Income Statement'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'ICICI Bank'
    AND m.category = 'Income Statement'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Axis Bank'
    AND m.category = 'Income Statement'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Kotak Mahindra Bank'
    AND m.category = 'Income Statement'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'HDFC Bank'
    AND m.category = 'Balance Sheet'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'ICICI Bank'
    AND m.category = 'Balance Sheet'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Axis Bank'
    AND m.category = 'Balance Sheet'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Kotak Mahindra Bank'
    AND m.category = 'Balance Sheet'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'HDFC Bank'
    AND m.category = 'Other Inputs'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'ICICI Bank'
    AND m.category = 'Other Inputs'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Axis Bank'
    AND m.category = 'Other Inputs'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT
    m.metric_name,
    bf.metric_value
FROM bank_financials bf
JOIN banks b
    ON bf.bank_id = b.bank_id
JOIN metrics m
    ON bf.metric_id = m.metric_id
WHERE b.bank_name = 'Kotak Mahindra Bank'
    AND m.category = 'Other Inputs'
    AND bf.fiscal_year = 2025
ORDER BY m.metric_id;
SELECT COUNT(*) AS total_observations
FROM bank_financials;
SELECT
    m.category,
    COUNT(*) AS total_observations
FROM bank_financials bf
JOIN metrics m
    ON bf.metric_id = m.metric_id
GROUP BY m.category
ORDER BY m.category;
