-- Chart 1 — Digital Payment Growth Over Time
-- Objective: Show how digital payment activity changed from 2023 to 2024.

SELECT
    "Month",
    "Year",
    "Month_Name",
    "Transaction_Volume_Million",
    "Transaction_Value_NGN_Trillion",
    "NIBSS_Data_Status",
    "NIBSS_Notes"
FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
ORDER BY "Month";

-- Chart 2 — Monthly NIBSS transaction value and volume
-- Purpose: Show the actual monthly transaction activity.
SELECT
    "Month",
    "Year",
    "Month_Name",
    "Transaction_Volume_Million",
    "Transaction_Value_NGN_Trillion",
    "NIBSS_Data_Status",
    "NIBSS_Notes"
FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
ORDER BY "Month";

/*
Chart 3 — Payment channel growth comparison
Purpose: Identify which CBN payment channels experienced the strongest growth.

We'll compare full-year 2022 and 2023 against their preceding years. 
We will keep 2024 H1 out of the annual growth calculation because it covers only six months.
*/
WITH channel_data AS (
    SELECT
        "Channel",
        "Period",
        SUM("Transaction_Volume") AS transaction_volume,
        SUM("Transaction_Value_NGN") AS transaction_value
    FROM cbn_epayment
    WHERE "Included_in_CBN_Total_EPayment" = 'Yes'
      AND "Channel" <> 'CBN Total E-Payment'
      AND "Period" IN ('2021', '2022', '2023')
    GROUP BY "Channel", "Period"
),
growth_data AS (
    SELECT
        *,
        LAG(transaction_volume) OVER (
            PARTITION BY "Channel"
            ORDER BY "Period"::INTEGER
        ) AS previous_volume,
        LAG(transaction_value) OVER (
            PARTITION BY "Channel"
            ORDER BY "Period"::INTEGER
        ) AS previous_value
    FROM channel_data
)
SELECT
    "Channel",
    "Period",
    transaction_volume,
    ROUND(transaction_value / 1000000000000, 2)
        AS transaction_value_trillion,
    ROUND(
        (transaction_volume / NULLIF(previous_volume, 0) - 1) * 100,
        2
    ) AS volume_growth_percent,
    ROUND(
        (transaction_value / NULLIF(previous_value, 0) - 1) * 100,
        2
    ) AS value_growth_percent
FROM growth_data
ORDER BY "Channel", "Period";

-- Chart 4 — CIC versus COB trends
-- Purpose: Understand how currency in circulation and currency outside banks changed over time.
SELECT
    "Month",
    ROUND(
        "Currency_in_Circulation_NGN_Mn" / 1000000,
        3
    ) AS currency_in_circulation_trillion,
    ROUND(
        "Currency_Outside_Banks_NGN_Mn" / 1000000,
        3
    ) AS currency_outside_banks_trillion,
    ROUND("COB_Share_Percent", 2) AS cob_share_percent
FROM monthly_master
ORDER BY "Month";

/*
hart 5 — ATM transaction trends
Purpose: Examine changes in ATM transaction volume and value.

This comes from the CBN dataset, not NIBSS.
*/
SELECT
    "Period",
    "Transaction_Volume",
    ROUND(
        "Transaction_Value_NGN" / 1000000000000,
        2
    ) AS transaction_value_trillion,
    "Data_Status",
    "Notes"
FROM cbn_epayment
WHERE "Channel" = 'ATM Transactions'
ORDER BY
    CASE "Period"
        WHEN '2021' THEN 1
        WHEN '2022' THEN 2
        WHEN '2023' THEN 3
        WHEN '2024 H1' THEN 4
    END;

-- Chart 6 — Digital payment trends across four policy periods
-- Purpose: Compare digital payment activity across the four phases of the naira redesign and cash shortage.
WITH classified_data AS (
    SELECT
        "Month",
        "Series_Label",
        "Transaction_Volume_Million",
        "Transaction_Value_NGN_Trillion",
        CASE
            WHEN "Month" < DATE '2022-11-01'
                THEN '1. Baseline'
            WHEN "Month" < DATE '2023-01-01'
                THEN '2. Transition'
            WHEN "Month" < DATE '2023-04-01'
                THEN '3. Acute Cash Shortage'
            ELSE '4. Post-Crisis Recovery'
        END AS policy_period
    FROM monthly_master
)
SELECT
    policy_period,
    "Series_Label",
    MIN("Month") AS period_start,
    MAX("Month") AS period_end,
    COUNT(*) AS months_in_period,
    COUNT("Transaction_Volume_Million") AS months_with_volume,
    ROUND(AVG("Transaction_Volume_Million"), 2)
        AS average_monthly_volume_million,
    ROUND(AVG("Transaction_Value_NGN_Trillion"), 2)
        AS average_monthly_value_trillion
FROM classified_data
GROUP BY policy_period, "Series_Label"
ORDER BY MIN("Month");

/*Chart 7 — Inflation and exchange-rate trends
Purpose: Examine the economic environment alongside digital payment activity.

We'll use 2023–2024 to keep the NIBSS broad e-payment series consistent.*/
SELECT
    "Month",
    "Headline_Inflation_YoY_Percent",
    "Official_USD_NGN_Monthly_Average",
    "Transaction_Volume_Million",
    "Transaction_Value_NGN_Trillion",
    "Inflation_Data_Status",
    "FX_Data_Status",
    "NIBSS_Data_Status"
FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
ORDER BY "Month";

