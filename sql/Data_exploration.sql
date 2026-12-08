/*Create the first table
We'll start with the most important one: Monthly_Master. 
It contains our monthly payment, cash, inflation and exchange-rate data in one table.
*/
CREATE TABLE public.monthly_master (
    "Month" DATE,
    "Year" INTEGER,
    "Month_Name" TEXT,
    "Headline_Inflation_YoY_Percent" NUMERIC,
    "Official_USD_NGN_Monthly_Average" NUMERIC,
    "Inflation_Data_Status" TEXT,
    "FX_Data_Status" TEXT,
    "Currency_Outside_Banks_NGN_Mn" NUMERIC,
    "Currency_in_Circulation_NGN_Mn" NUMERIC,
    "COB_as_Share_of_CIC" NUMERIC,
    "Series_Label" TEXT,
    "Transaction_Value_NGN_Trillion" NUMERIC,
    "Transaction_Volume_Million" NUMERIC,
    "NIBSS_Data_Status" TEXT,
    "NIBSS_Notes" TEXT,
    "CBN_Cash_Data_Status" TEXT,
    "Interpretation_Note" TEXT,
    "Original_Series_Label" TEXT,
    "Series_Naming_Note" TEXT,
    "COB_Share_Percent" NUMERIC
);
-- Confirm the import
SELECT *
FROM monthly_master
LIMIT 10;

-- Then check the number of records:
SELECT COUNT(*)
FROM monthly_master;

-- We expect 48 monthly records, covering January 2021 to December 2024. YES
-- EDA Exercise 1: Understanding the dataset.
-- The period covered. The number of records per year.Whether any months are missing.

-- Query 1: Check the date range
SELECT
    MIN("Month") AS first_month,
    MAX("Month") AS last_month,
    COUNT(*) AS total_records
FROM monthly_master;

/* What this query does:
- MIN() finds the earliest month.
- MAX() finds the latest month.
- COUNT() counts all records.
Expected result: January 2021 to December 2024, with 48 records. YES
*/

-- Query 2: Check records per year
SELECT
    "Year",
    COUNT(*) AS monthly_records
FROM monthly_master
GROUP BY "Year"

-- RESULT CORRECT
-- Query 3: Check for duplicate months. We need to ensure that no month appears more than once.

SELECT
    "Month",
    COUNT(*) AS occurrences
FROM monthly_master
GROUP BY "Month"
HAVING COUNT(*) > 1
ORDER BY "Month";

/*What we're checking:
- GROUP BY groups records with the same month.
- HAVING COUNT(*) > 1 returns only duplicated months.
Expected result: 0 rows.
ORDER BY "Year";*/

-- Query 4: Check missing values. Now let's check whether important columns contain NULL values.

SELECT
    COUNT(*) FILTER (WHERE "Transaction_Value_NGN_Trillion" IS NULL) AS missing_values,
    COUNT(*) FILTER (WHERE "Transaction_Volume_Million" IS NULL) AS missing_volumes,
    COUNT(*) FILTER (WHERE "Currency_Outside_Banks_NGN_Mn" IS NULL) AS missing_cob,
    COUNT(*) FILTER (WHERE "Currency_in_Circulation_NGN_Mn" IS NULL) AS missing_cic,
    COUNT(*) FILTER (WHERE "Headline_Inflation_YoY_Percent" IS NULL) AS missing_inflation,
    COUNT(*) FILTER (WHERE "Official_USD_NGN_Monthly_Average" IS NULL) AS missing_exchange_rate
FROM monthly_master;

/*Why this matters: Missing values can affect calculations and conclusions. 
We also need to distinguish genuinely unavailable figures from accidental omissions.

Calculate 2024 H1 channel shares
*/

SELECT
    "Channel",
    "Transaction_Volume",

    ROUND(
        "Transaction_Volume"::NUMERIC
        / SUM("Transaction_Volume") OVER () * 100,
        2
    ) AS channel_share_percent

FROM cbn_epayment
WHERE "Period" = '2024 H1'
  AND "Included_in_CBN_Total_EPayment" = 'Yes'
  AND "Channel" <> 'CBN Total E-Payment'

ORDER BY "Transaction_Volume" DESC;

/*
It is important because it helps us test a central part of our research question: 
Are Nigerians increasingly using digital alternatives to traditional ATM transactions?

Let's measure the relative transaction volumes.
Step 11: Compare POS + Mobile App against ATM
I suggest we investigate the growth of POS and Mobile App payments relative to ATM transactions. 
That will help us build a stronger narrative around the changing payment-channel mix.
*/

SELECT
    "Period",

    SUM("Transaction_Volume")
        FILTER (
            WHERE "Channel" IN (
                'POS Transactions',
                'Mobile App Transfers'
            )
        ) AS pos_mobile_volume,

    SUM("Transaction_Volume")
        FILTER (
            WHERE "Channel" = 'ATM Transactions'
        ) AS atm_volume,

    ROUND(
        SUM("Transaction_Volume") FILTER (
            WHERE "Channel" IN (
                'POS Transactions',
                'Mobile App Transfers'
            )
        )::NUMERIC
        / NULLIF(
            SUM("Transaction_Volume") FILTER (
                WHERE "Channel" = 'ATM Transactions'
            ), 0
        ),
        2
    ) AS pos_mobile_to_atm_ratio
	
FROM cbn_epayment
WHERE "Included_in_CBN_Total_EPayment" = 'Yes'
GROUP BY "Period"
ORDER BY
    CASE
        WHEN "Period" = '2021' THEN 1
        WHEN "Period" = '2022' THEN 2
        WHEN "Period" = '2023' THEN 3
        WHEN "Period" = '2024 H1' THEN 4
    END;

/*
Let's move to the policy timeline analysis. This is where we connect the payment trends to the 2023 cash shortage period.

We'll divide the period into four phases:
Phase	Period
Baseline	Jan 2021 – Oct 2022
Transition	Nov – Dec 2022
Acute cash shortage	Jan – mid-March 2023
Post-crisis recovery	Late March 2023 – Dec 2024

Step 12: Create a policy-period classification
We'll classify each month in your existing monthly_master table.
*/
SELECT
    "Month",
    "Year",
    "Transaction_Volume_Million",
    "Transaction_Value_NGN_Trillion",

    CASE
        WHEN "Month" < DATE '2022-11-01'
            THEN 'Baseline'

        WHEN "Month" < DATE '2023-01-01'
            THEN 'Transition'

        WHEN "Month" < DATE '2023-04-01'
            THEN 'Acute Cash Shortage'

        ELSE 'Post-Crisis Recovery'
    END AS policy_period

FROM monthly_master
WHERE "Month" >= DATE '2021-01-01'
ORDER BY "Month";

/*
Good. The policy-period classification is working.

But we've spotted an important data limitation:
- Baseline: Most monthly transaction volumes are unavailable.
- Transition: Only November 2022 has a recorded volume.
- Acute shortage: All three months have recorded volumes.
- Post-crisis recovery: All 21 months have recorded volumes, although August 2024 is estimated.
So we cannot fairly compare average transaction volumes across all four phases. We can make a stronger comparison between the acute shortage and post-crisis periods because both use the Broad E-Payment series.
Step 13: Compare acute shortage with post-crisis recovery
*/
SELECT
    CASE
        WHEN "Month" < DATE '2023-04-01'
            THEN 'Acute Cash Shortage'
        ELSE 'Post-Crisis Recovery'
    END AS policy_period,

    COUNT(*) AS months_in_period,

    COUNT("Transaction_Volume_Million")
        AS months_with_volume,

    ROUND(
        AVG("Transaction_Volume_Million"), 2
    ) AS average_monthly_volume_million,

    ROUND(
        AVG("Transaction_Value_NGN_Trillion"), 2
    ) AS average_monthly_value_trillion

FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
GROUP BY
    CASE
        WHEN "Month" < DATE '2023-04-01'
            THEN 'Acute Cash Shortage'
        ELSE 'Post-Crisis Recovery'
    END
ORDER BY
    MIN("Month");

/*Let's examine the monthly trend
I want to see whether digital transaction volumes remained consistently high throughout the recovery period or experienced major declines.
*/

SELECT
    "Month",
    "Transaction_Volume_Million",
    "Transaction_Value_NGN_Trillion"
FROM monthly_master
WHERE "Month" >= DATE '2023-01-01'
ORDER BY "Month";

/*
Compare quarterly trends
Monthly figures can fluctuate. Quarterly figures will help us see whether digital payment activity continued growing over time.
*/
WITH quarterly_data AS (
    SELECT
        DATE_TRUNC('quarter', "Month")::DATE AS quarter_start,
        SUM("Transaction_Volume_Million") AS quarterly_volume_million,
        SUM("Transaction_Value_NGN_Trillion") AS quarterly_value_trillion
    FROM monthly_master
    WHERE "Month" BETWEEN DATE '2023-01-01' AND DATE '2024-12-31'
    GROUP BY DATE_TRUNC('quarter', "Month")
)
SELECT
    quarter_start,
    ROUND(quarterly_volume_million, 2) AS quarterly_volume_million,
    ROUND(quarterly_value_trillion, 2) AS quarterly_value_trillion
FROM quarterly_data
ORDER BY quarter_start;

-- Let's calculate the year-on-year growth directly in PostgreSQL so the result is reproducible.
WITH quarterly_data AS (
    SELECT
        DATE_TRUNC('quarter', "Month")::DATE AS quarter_start,
        EXTRACT(YEAR FROM "Month") AS year,
        EXTRACT(QUARTER FROM "Month") AS quarter,
        SUM("Transaction_Volume_Million") AS quarterly_volume_million,
        SUM("Transaction_Value_NGN_Trillion") AS quarterly_value_trillion
    FROM monthly_master
    WHERE "Month" BETWEEN DATE '2023-01-01'
                      AND DATE '2024-12-31'
    GROUP BY 1, 2, 3
),
growth AS (
    SELECT *,
        LAG(quarterly_volume_million) OVER (
            PARTITION BY quarter
            ORDER BY year
        ) AS previous_year_volume,
        LAG(quarterly_value_trillion) OVER (
            PARTITION BY quarter
            ORDER BY year
        ) AS previous_year_value
    FROM quarterly_data
)
SELECT
    quarter,
    year,
    ROUND(quarterly_volume_million, 2) AS volume_million,
    ROUND(quarterly_value_trillion, 2) AS value_trillion,
    ROUND(
        (quarterly_volume_million / NULLIF(previous_year_volume, 0) - 1) * 100,
        2
    ) AS volume_yoy_growth_percent,
    ROUND(
        (quarterly_value_trillion / NULLIF(previous_year_value, 0) - 1) * 100,
        2
    ) AS value_yoy_growth_percent
FROM growth
ORDER BY year, quarter;

/*
We've completed the main trend and quarterly growth analysis. The next step is to examine whether the growth in digital payments was accompanied by a return to cash usage.

This is important because our research question is not just whether digital payments increased, but whether the change lasted.
Next: Compare cash outside banks with digital payment activity
Let's calculate their annual averages side by side.
*/
SELECT
    "Year",
    ROUND(AVG("Currency_Outside_Banks_NGN_Mn") / 1000000, 2)
        AS average_cash_outside_banks_trillion,
    ROUND(AVG("Transaction_Volume_Million"), 2)
        AS average_monthly_digital_volume_million,
    ROUND(AVG("Transaction_Value_NGN_Trillion"), 2)
        AS average_monthly_digital_value_trillion
FROM monthly_master
WHERE "Year" BETWEEN 2023 AND 2024
GROUP BY "Year"
ORDER BY "Year";

-- Examine the relationship between cash and digital payments monthly
-- Let's see whether both indicators moved in the same direction over time.

SELECT
    "Month",
    ROUND(
        "Currency_Outside_Banks_NGN_Mn" / 1000000,
        3
    ) AS cash_outside_banks_trillion,
    ROUND("Transaction_Volume_Million", 2)
        AS digital_volume_million
FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
ORDER BY "Month";

-- Let's measure the relationship
-- We can calculate the correlation between monthly cash outside banks and digital transaction volume.
SELECT
    ROUND(
        CORR(
            "Currency_Outside_Banks_NGN_Mn",
            "Transaction_Volume_Million"
        )::NUMERIC,
        3
    ) AS cash_digital_correlation
FROM monthly_master
WHERE "Month" BETWEEN DATE '2023-01-01'
                  AND DATE '2024-12-31'
  AND "Currency_Outside_Banks_NGN_Mn" IS NOT NULL
  AND "Transaction_Volume_Million" IS NOT NULL;

-- Let's calculate the month-to-month percentage changes for both indicators.
WITH monthly_changes AS (
    SELECT
        "Month",
        "Currency_Outside_Banks_NGN_Mn",
        "Transaction_Volume_Million",

        LAG("Currency_Outside_Banks_NGN_Mn")
            OVER (ORDER BY "Month") AS previous_cash,

        LAG("Transaction_Volume_Million")
            OVER (ORDER BY "Month") AS previous_digital_volume

    FROM monthly_master
    WHERE "Month" BETWEEN DATE '2022-12-01'
                      AND DATE '2024-12-31'
),
percentage_changes AS (
    SELECT
        "Month",

        (
            "Currency_Outside_Banks_NGN_Mn" /
            NULLIF(previous_cash, 0) - 1
        ) * 100 AS cash_growth_percent,

        (
            "Transaction_Volume_Million" /
            NULLIF(previous_digital_volume, 0) - 1
        ) * 100 AS digital_growth_percent

    FROM monthly_changes
)
SELECT
    ROUND(
        CORR(cash_growth_percent, digital_growth_percent)::NUMERIC,
        3
    ) AS monthly_growth_correlation
FROM percentage_changes
WHERE cash_growth_percent IS NOT NULL
  AND digital_growth_percent IS NOT NULL;