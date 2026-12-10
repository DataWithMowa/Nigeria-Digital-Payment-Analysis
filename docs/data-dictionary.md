# Data Dictionary
## Nigeria’s Digital Payment Revolution: Did the 2023 Cash Shortage Permanently Change How Nigerians Pay?

This document explains the main datasets, fields, units, and calculations used in the project.

## 1. Dataset: `monthly_master`

**Purpose:** Contains monthly digital payment activity, cash indicators, inflation, and exchange-rate data from January 2021 to December 2024.

| Column | Data type | Description |
|---|---|---|
| `Month` | DATE | First day of each calendar month. Main time key. |
| `Year` | INTEGER | Calendar year. |
| `Month_Name` | TEXT | Month abbreviation. |
| `Headline_Inflation_YoY_Percent` | NUMERIC | Headline inflation rate, year-on-year (%). |
| `Official_USD_NGN_Monthly_Average` | NUMERIC | Monthly average exchange rate in naira per US dollar. |
| `Inflation_Data_Status` | TEXT | Reliability or availability status of inflation data. |
| `FX_Data_Status` | TEXT | Reliability or availability status of exchange-rate data. |
| `Currency_Outside_Banks_NGN_Mn` | NUMERIC | Currency outside deposit money banks, in ₦ millions. |
| `Currency_in_Circulation_NGN_Mn` | NUMERIC | Currency in circulation, in ₦ millions. |
| `COB_as_Share_of_CIC` | NUMERIC | Currency outside banks as a proportion of currency in circulation. |
| `Series_Label` | TEXT | Identifies the payment series, such as NIP Only or Broad E-Payment. |
| `Transaction_Value_NGN_Trillion` | NUMERIC | Transaction value in ₦ trillions. |
| `Transaction_Volume_Million` | NUMERIC | Number of transactions in millions. |
| `NIBSS_Data_Status` | TEXT | Indicates whether a payment figure is actual, rounded, estimated, or missing. |
| `NIBSS_Notes` | TEXT | Notes about the payment data and its limitations. |
| `CBN_Cash_Data_Status` | TEXT | Status of the cash indicator data. |
| `Interpretation_Note` | TEXT | Important context for interpreting the record. |

**Important:** The NIBSS series label changes over time. The 2021–2022 figures are NIP-only, while the 2023–2024 figures are broad e-payment. They should not be treated as one continuous series without qualification.

## 2. Dataset: `cbn_epayment`

**Purpose:** Contains annual payment channel transaction volumes and values reported by the Central Bank of Nigeria. The 2024 records cover January to June only.

| Column | Data type | Description |
|---|---|---|
| `Period` | TEXT | Reporting period: 2021, 2022, 2023, or 2024 H1. |
| `Channel` | TEXT | Payment channel or aggregate category. |
| `Transaction_Volume` | BIGINT | Number of transactions recorded. |
| `Transaction_Value_NGN` | NUMERIC | Nominal transaction value in naira. |
| `Included_in_CBN_Total_EPayment` | TEXT | Indicates whether the channel is included in the CBN e-payment total. |
| `Data_Status` | TEXT | Status or qualification attached to the data. |
| `Source` | TEXT | Name of the source. |
| `Source_URL` | TEXT | Source webpage. |
| `Notes` | TEXT | Additional information about the record. |

**Payment channels included:**
- ATM Transactions
- Direct Debits
- Mobile App Transfers
- NEFT Transfers
- Online/Internet Transfers
- POS Transactions
- RTGS Transfers
- USSD Transfers

**Important:** Cheques and MMOs are reported separately but excluded from the CBN total e-payment figure in this dataset. The aggregate `CBN Total E-Payment` row should not be added to individual channel rows.

## 3. Dataset: `monthly_cpi`

**Purpose:** Provides the monthly Consumer Price Index used to adjust nominal transaction values for changes in the general price level.

| Column | Data type | Description |
|---|---|---|
| `Month` | DATE or TEXT | Calendar month used to join with the monthly master dataset. |
| `Year` | INTEGER | Calendar year. |
| `Month_Name` | TEXT | Month abbreviation. |
| `CPI_Index` | NUMERIC | Consumer Price Index for the month. |

**Coverage:** January 2023 to December 2024.

**Important:** This project CPI table is reconstructed from the CPI values used in the analysis. It should be checked against the original NBS publications before being presented as a direct official data extract. Preserve the CPI base used by the source; do not mix different CPI bases without adjustment.

## 4. Important Measures and Calculations

| Measure | Meaning |
|---|---|
| Year-on-Year Growth | Percentage change in a metric compared with the same period in the previous year. |
| Average Transaction Value | Total transaction value divided by transaction volume. |
| Channel Share | A channel's transaction volume divided by the total volume of included CBN channels. |
| Volume Index | Transaction volume expressed relative to a selected base period, set to 100. |
| Value Index | Transaction value expressed relative to a selected base period, set to 100. |
| CPI-Adjusted Value | Nominal transaction value adjusted for changes in the CPI. |
| COB Share | Currency outside banks divided by currency in circulation, multiplied by 100. |
| Correlation | Statistical measure of the direction and strength of the relationship between two variables. It does not establish causation. |

### CPI Adjustment

The project uses 2023 average prices as the comparison basis when adjusting transaction values.

The general adjustment is:

`Real Value = Nominal Value × (Base Period CPI / Current Period CPI)`

### Growth Rate

`Growth Rate (%) = ((Current Value - Previous Value) / Previous Value) × 100`

### Channel Share

`Channel Share (%) = (Channel Volume / Total Included Channel Volume) × 100`

## 5. Data Quality and Interpretation Notes

- Blank transaction volumes mean the figure was not available in the collected sources. They do not mean zero transactions.
- Estimated and rounded values should remain identifiable.
- Nominal transaction values are not adjusted for inflation unless explicitly stated.
- CBN and NIBSS datasets have different definitions and coverage. Keep them separate.
- CBN 2024 e-payment data covers only the first half of the year.
- ATM transactions represent activity recorded through the ATM channel and should not automatically be described as cash withdrawals.
- Currency outside banks is not a direct measure of cash spending.
- Correlation between cash and digital payment indicators does not prove that one caused changes in the other.
- The project is observational and should be interpreted with these limitations in mind.
