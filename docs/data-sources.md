# Data Sources
## Nigeria’s Digital Payment Revolution: Did the 2023 Cash Shortage Permanently Change How Nigerians Pay?

This document records the main sources used to build the project datasets.

The study covers 2021–2024 and combines payment statistics, cash indicators, inflation data, exchange-rate data, and policy information.

## 1. Central Bank of Nigeria (CBN)

### CBN Money and Credit Statistics

**Publisher:** Central Bank of Nigeria  
**Data used:** Currency in circulation and currency outside banks.  
**Frequency:** Monthly  
**Coverage:** January 2021 – December 2024  
**Source:** https://www.cbn.gov.ng/rates/mnycredit.html

**Application in the project:**
- Examining changes in currency outside banks.
- Tracking currency in circulation.
- Comparing cash indicators with digital payment activity.

**Limitations:**
- Currency outside banks and currency in circulation are different measures.
- Values are recorded in naira millions.
- Currency outside banks does not directly measure how much cash Nigerians spent.

### CBN ePayment Statistics

**Publisher:** Central Bank of Nigeria  
**Data used:** Annual payment channel transaction volumes and values.  
**Frequency:** Annual, with 2024 covering the first half only.  
**Coverage:** 2021 – 2024 H1  
**Source:** https://www.cbn.gov.ng/PaymentsSystem/ePaymentStatistics.html

**Application in the project:**
- Comparing the growth of payment channels.
- Examining the changing share of POS, mobile app, ATM, and other channels.
- Analysing transaction volumes and values.

**Limitations:**
- 2024 data covers January–June only.
- Cheques and MMOs are excluded from the CBN total e-payment figure used in this project.
- ATM-channel transactions should not automatically be interpreted as cash withdrawals.

## 2. Nigeria Inter-Bank Settlement System (NIBSS)

**Publisher:** Nigeria Inter-Bank Settlement System (NIBSS)  
**Website:** https://nibss-plc.com.ng/

NIBSS publications were used to obtain annual and monthly digital payment statistics.

### NIBSS 2022 Cashless Transaction Report

**Source:** https://nibss-plc.com.ng/cashless-transaction-rise-to-n395tn/

**Data used:** 2022 NIP, POS, and cashless transaction information.

**Application in the project:**
- Understanding payment activity before the 2023 cash shortage.
- Providing historical context for digital payment adoption.

**Limitation:** NIP volume figures may differ across published reports. The project retains its selected figures and documents the uncertainty.

### NIBSS 2023 E-Payment Report

**Source:** https://nibss-plc.com.ng/nigeria-recorded-n600-trillion-e-payment-transactions-in-2023/

**Data used:** 2023 broad e-payment transaction value and volume.

**Application in the project:**
- Examining digital payment activity during and after the cash shortage.
- Comparing payment activity with cash indicators and economic conditions.

**Important:** The reported broad e-payment totals must not be labelled as NIP-only transactions.

### NIBSS 2024 Digital Payments Report

**Source:** https://nibss-plc.com.ng/nigerias-digital-payments-surge-to-n1-07-quadrillion-as-nibss-defines-future/

**Data used:** 2024 broad e-payment transaction value and volume.

**Application in the project:**
- Assessing whether digital payment activity remained elevated after the 2023 cash shortage.
- Comparing 2023 and 2024 broad e-payment activity.

**Important:** The 2024 broad e-payment figures are not directly interchangeable with the 2021–2022 NIP-only series.

## 3. National Bureau of Statistics (NBS)

**Publisher:** National Bureau of Statistics, Nigeria  
**Data used:** Monthly headline inflation and Consumer Price Index information.  
**Frequency:** Monthly  
**Coverage:** 2021–2024  
**Source:** https://www.nigerianstat.gov.ng/

**Application in the project:**
- Providing economic context for changes in transaction values.
- Adjusting nominal transaction values for inflation.
- Helping distinguish nominal growth from changes after price-level adjustment.

**Limitations:**
- The project uses the pre-2025 CPI base (2009=100) for its historical analysis.
- CPI values used in the reconstructed monthly CPI table should be checked against the original NBS publications before publication.
- CPI-adjusted figures are estimates of changes in value at a common price level, not direct measures of transaction purchasing power.

## 4. Exchange-Rate Data

**Publisher:** Central Bank of Nigeria (CBN)  
**Data used:** Monthly average official USD/NGN exchange-rate series supplied for the project.  
**Frequency:** Monthly  
**Coverage:** 2021–2024  
**Source:** https://www.cbn.gov.ng/

**Application in the project:**
- Providing economic context for changes in nominal transaction values.
- Examining exchange-rate movements alongside inflation and digital payment trends.

**Limitations:**
- The exact exchange-rate series definition should be retained as supplied.
- Changes in exchange-rate reporting and market structure during 2023–2024 should be considered before making comparisons.

## 5. POS Transaction Context

**Publisher:** Nairametrics  
**Data used:** 2024 POS transaction value and deployment context.  
**Coverage:** 2024  
**Source:** https://nairametrics.com/2025/02/04/pos-transactions-surge-to-18-trillion-in-2024-as-fintechs-expand-terminal-deployment/

**Application in the project:**
- Providing additional context for POS activity in Nigeria.
- Supporting the corrected 2024 NIBSS POS figure of ₦18.00 trillion and 1.5 billion transactions.

**Limitation:** This is a secondary publication. It is used for supporting context and should not be merged with CBN POS figures as though both datasets have identical definitions.

## 6. Policy Timeline Sources

**Publishers:** Central Bank of Nigeria and Supreme Court of Nigeria  
**Data used:** Naira redesign announcements, cash withdrawal restrictions, old-note deadlines, and policy-related decisions.  
**Coverage:** 2022–2023  
**Source starting point:** https://www.cbn.gov.ng/

**Application in the project:**
- Defining the baseline, transition, acute cash shortage, and post-crisis recovery periods.
- Providing context for interpreting changes in payment activity.

**Limitation:** Policy announcement dates and dates when changes became operational may differ. They should be treated as separate events where relevant.

## 7. General Source and Data Handling Notes

1. The CBN and NIBSS datasets are kept separate because their coverage and definitions differ.
2. NIP-only figures are not combined with broad e-payment totals without clear qualification.
3. The 2024 CBN e-payment dataset represents six months, not a full year.
4. Missing values are not replaced with zero or unsupported estimates.
5. Rounded and estimated figures are identified in the working dataset.
6. The project is observational. The data can show patterns and relationships, but it cannot establish that the 2023 cash shortage alone caused changes in digital payment activity.

**Source verification note:** The links above are recorded in the project's source register. Before public release, confirm that each link still resolves to the intended publication and, where possible, add the exact report title, publication date, and archived document used.
