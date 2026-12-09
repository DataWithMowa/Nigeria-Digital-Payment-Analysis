# Nigeria's Digital Payment Revolution

### Did the 2023 Cash Shortage Permanently Change How Nigerians Pay?

<img width="2560" height="640" alt="digital-payment-banner" src="https://github.com/user-attachments/assets/76b457ff-743b-41d2-90c4-bf1218f8b7c7" />

### If another major cash disruption happens in Nigeria, what can banks, fintechs and businesses learn from the 2023 experience to prepare better?
This is the story behind this end-to-end data analytics project exploring Nigeria's digital payment trends between 2021 and 2024, with particular attention to the 2023 naira redesign and cash shortage.

---

## 1. Real-Life Business Applications

This analysis has practical applications for banks, fintech companies, payment service providers and businesses operating in Nigeria.

It can help organisations:

- **Prepare for future cash disruptions:** Understand how payment behaviour changed during and after the 2023 cash shortage.
- **Improve payment infrastructure:** Identify growing payment channels and make better decisions about infrastructure capacity.
- **Support product development:** Understand the increasing role of POS and mobile app payments in Nigeria's payment ecosystem.
- **Improve customer experience:** Identify changing payment preferences and the channels customers increasingly rely on.
- **Make informed business decisions:** Use historical payment trends to plan for economic uncertainty and changing consumer behaviour.

**1. For banks**

Banks can use these findings to:

- Decide where to invest more: mobile banking, POS infrastructure, online transfers or ATM services.
- Understand changing customer payment preferences.
- Plan for periods when access to physical cash becomes difficult.
- Improve the reliability of digital payment services.

Example: If mobile app and POS transactions are growing rapidly, a bank may prioritise mobile banking infrastructure, transaction reliability and customer support.

**2. For fintech companies**

Companies like Flutterwave and Paystack can use this type of analysis to:

- Identify growing payment channels.
- Understand opportunities in merchant payments.
- Anticipate changing payment needs.
- Decide where to improve their payment products.

Example: If POS and mobile payments are gaining prominence, fintechs can explore better merchant payment solutions and more reliable transaction processing.

**3. For the Central Bank and policymakers**

The analysis can help policymakers understand:

- How people respond to changes in monetary policy.
- Whether digital payment activity remains high after a cash crisis.
- Whether cash and digital payment systems coexist.
- Where payment infrastructure may need improvement.

Example: Before implementing another currency-related policy, policymakers could study how the previous disruption affected payment behaviour.

**4. For businesses and merchants**

Businesses can use the findings to:

- Decide whether to accept cash, transfers, cards or multiple payment methods.
- Prepare for payment disruptions.
- Understand the importance of having alternative payment options.
- Reduce dependence on a single payment channel.

Example: A supermarket might maintain POS, bank transfer and cash options rather than depend entirely on one payment method.

---

## 2. Project Overview

The project investigates how digital payment activity in Nigeria changed between 2021 and 2024.

The central research question is:

**Did the 2023 cash shortage permanently change how Nigerians pay, or was the increase in digital payments temporary?**

To investigate this, I analysed digital payment transaction data alongside cash and economic indicators, including currency outside banks, currency in circulation, inflation and exchange rates.

The analysis explores whether digital payment activity remained elevated after the immediate cash shortage period and how the composition of payment channels changed.

### Project Purpose

To analyse how Nigeria's 2023 cash shortage coincided with changes in digital payment activity, identify payment channels experiencing significant growth, examine the relationship between cash holdings and digital transactions, and derive insights that can inform payment strategy, financial infrastructure planning and policy decisions.

### The Central Business Question

**If another major cash disruption happens in Nigeria, what can banks, fintechs and businesses learn from the 2023 experience to prepare better?**

That is the real-world value of this project. It turns historical data into lessons that can inform future decisions.

---

## 3. Key Findings

- Digital payment transaction volume increased by **15.92% in 2024** compared with 2023.
- Nominal transaction value increased by **79.70%**. After CPI adjustment, the estimated increase was **35.36%**.
- POS transaction volume grew by **153.42%** between 2022 and 2023.
- Mobile app transfer volume grew by **182.56%** over the same period.
- The combined share of POS and mobile app transactions increased from **26.03% in 2022 to 39.01% in 2023** within the included CBN payment channels.
- Average monthly currency outside banks increased by **83.18% in 2024** compared with 2023.

These findings suggest that digital payment activity remained high beyond the immediate cash shortage period. However, the growth of digital payments did not mean that Nigerians stopped relying on cash.

In a nutshell, yes, digital payment activity increased in Nigeria and remained high even after the 2023 cash shortage.

---

## 4. Tools and Technologies

| Tool | Application |
|---|---|
| PostgreSQL | Data storage, querying and analysis |
| SQL | Data exploration, aggregation, calculations and trend analysis |
| Tableau | Interactive dashboards and data visualisation |
| Microsoft Excel | Data inspection and preparation |

---

## 5. Project Workflow

The project followed these stages:

1. **Data collection:** Collected historical payment and economic data from CBN and NIBSS publications.
2. **Data preparation:** Inspected, cleaned and organised the datasets.
3. **Database management:** Stored the prepared datasets in PostgreSQL.
4. **Exploratory analysis:** Used SQL to investigate trends, growth rates, channel performance and relationships between cash and digital payment activity.
5. **Visualisation:** Connected the analysis outputs to Tableau and developed interactive dashboards.
6. **Interpretation:** Translated the findings into business insights while considering data limitations.

---

## 6. Interactive Tableau Dashboards

**[View the Interactive Tableau Dashboard](https://public.tableau.com/app/profile/mowaninuola.umarudeen/viz/NigeriaDigitalPaymentProject/01DigitalPaymentTrends)**

The project contains four dashboards:

### Dashboard 1: Digital Payment Trends

Examines changes in digital payment transaction volume and value between January 2023 and December 2024.

![Digital Payment Trends](images/dashboard-01-digital-payment-trends.png)

### Dashboard 2: Payment Channel Analysis

Compares the growth of different payment channels, including POS, mobile app transfers, ATM transactions and other channels.

![Payment Channel Analysis](images/dashboard-02-payment-channel-analysis.png)

### Dashboard 3: Cash and Economic Context

Examines currency outside banks, currency in circulation, inflation and exchange-rate trends to provide broader economic context.

![Cash and Economic Context](images/dashboard-03-cash-economic-context.png)

### Dashboard 4: Policy Period Analysis

Compares payment activity across four periods: baseline, transition, acute cash shortage and post-crisis recovery.

![Policy Period Analysis](images/dashboard-04-policy-period-analysis.png)

---

## 7. Data Reliability and Limitations

The analysis was designed with attention to data quality, calculation accuracy and responsible interpretation.

### What Can Be Trusted?

- The SQL calculations and aggregations were checked against the exported analysis datasets.
- Tableau dashboard figures were validated against their underlying CSV outputs.
- The 2023–2024 monthly NIBSS comparisons use consistent series labels and coverage within the collected dataset.
- CBN payment channel comparisons were performed within the same dataset.
- Missing values were preserved rather than automatically treated as zero.

### Important Limitations

- Some monthly transaction-volume figures for 2021 and 2022 were unavailable in the collected public data.
- August 2024 NIBSS transaction volume is an estimate, not a published actual.
- CBN channel data for 2024 covers only the first half of the year. It should not be interpreted as a full-year result.
- CBN and NIBSS datasets have different definitions and coverage. They were analysed separately rather than combined indiscriminately.
- Transaction values are nominal unless explicitly adjusted for inflation. Inflation and exchange-rate movements affect comparisons over time.
- Currency outside banks measures cash held outside the banking system; it does not directly measure cash spending.
- The analysis identifies trends and relationships. It does not establish that the 2023 cash shortage alone caused changes in payment behaviour.

### What the Data Does Not Tell Us

The data is largely national and aggregated. It does not reveal:

- Exactly how individual Nigerians changed their payment habits.
- Which states experienced the greatest changes.
- How much revenue individual banks gained.
- How much of the growth was directly caused by the naira redesign.

Therefore, the findings should guide strategic thinking, not be presented as precise forecasts or proof of individual customer behaviour.

**Overall reliability assessment:** The dashboard is a reliable representation of the collected datasets and the calculations performed on them, subject to the stated source and coverage limitations. It is suitable for exploratory analysis and evidence-based discussion, but it should not be treated as a complete record of every payment made in Nigeria.

---

## 8. Business Insights

The analysis highlights several important considerations:

- Digital payment activity remained elevated beyond the immediate cash shortage period.
- POS and mobile app transactions became increasingly important within the included CBN payment channels.
- Cash and digital payments continued to coexist.
- Businesses and financial institutions should consider both payment methods when planning infrastructure and customer services.
- Payment trends should be interpreted alongside inflation, exchange rates and other economic conditions.

---

## 9. Project Conclusion

Nigeria's digital payment activity remained high after the 2023 cash shortage, with further growth recorded in 2024.

At the same time, currency held outside banks also increased.

This suggests that Nigeria's payment environment is not simply moving from cash to digital payments. Both continue to play important roles.

The project demonstrates how SQL, PostgreSQL and Tableau can be used to investigate a real-world business question, uncover trends and translate data into practical business insights.

---

## 10. Project Documentation

Additional project materials are available in this repository:

- `sql/` – SQL scripts used for analysis.
- `docs/` – Technical report, data dictionary and source documentation.
- `images/` – Dashboard screenshots.
- `data/` – Selected processed datasets, where available.
- `tableau/` - Tableau workbook with its supporting extracts, resources, sheets, calculations and dashboard layouts.

---

## Author

**Data Analytics Portfolio Project**

Tools: PostgreSQL | SQL | Tableau | Microsoft Excel

## Questions or Feedback?

Reach out directly:

- 💼 **LinkedIn:** [Mowaninuola Umarudeen](https://www.linkedin.com/in/mowaninuolaumarudeen/)
- 📧 **Email:** [mowatheanalyst@gmail.com](mailto:mowatheanalyst@gmail.com)
