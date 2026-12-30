<div align="center">

# 🏦 Bank Customer Campaign & Deposit Intelligence

### Which customers will say yes to a term deposit — and who should the bank call first?

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Statistics](https://img.shields.io/badge/Statistics-0A2F52?style=for-the-badge)
![DAX](https://img.shields.io/badge/DAX-C99700?style=for-the-badge)

**End-to-end data analytics project** · UCI Bank Marketing data · 45,211 customers · Python + SQL + Statistics + Power BI

[Portfolio](https://bucolic-bavarois-e06cf7.netlify.app) · [LinkedIn](https://www.linkedin.com/in/ambati-jagan2002) · [GitHub](https://github.com/Ambati4422)

</div>

---

## 📌 Executive Summary

A Portuguese bank ran phone marketing campaigns to sell term deposits. Only **11.7% of 45,211 customers subscribed** — but conversion is not random. Customers who succeeded in a previous campaign convert at **64.7%**, customers aged 65+ at **42.6%**, and students at **28.7%**, while blue-collar customers convert at just **7.3%** and repeated calling destroys results (14.6% on the first call → 5.8% at 6+ calls).

This project analyses the full campaign end to end — data cleaning and segmentation in Python, business queries in SQL, hypothesis testing in statistics, a transparent pre-call priority score, and a **5-page, 80-visual Power BI dashboard** in a Navy Gold Premium theme. The headline result: calling only the **High + Medium priority tiers (15.9% of customers)** would have captured **40.8% of all subscriptions** in an in-sample backtest — targeting beats volume.

## 🔑 Key KPIs

| KPI | Value |
|---|---|
| Customers analysed | **45,211** |
| Subscribed to term deposit | **5,289** |
| Overall conversion | **11.7%** |
| High-priority tier conversion | **53.5%** (1,893 customers, 4.2% of base) |
| Previous-campaign success conversion | **64.7%** |
| Top segment | **65+ retired — 44.4%** |
| Average balance (subscribed vs not) | **1,804 vs 1,304** (p < 0.001) |
| High + Medium capture | **15.9% of customers → 40.8% of subscriptions** (in-sample backtest) |

## 💡 Key Findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | Age conversion is U-shaped | 65+ **42.6%**, 18–25 **24.0%**, but 36–55 only ~**9.4%** |
| 2 | Students and retired customers convert best | Student **28.7%**, retired **22.8%**, blue-collar **7.3%** |
| 3 | Previous success is the strongest signal | poutcome = success → **64.7%** conversion |
| 4 | More calls = worse results | 1 call **14.6%** → 6+ calls **5.8%** |
| 5 | Contact channel matters | Cellular **14.9%** vs unknown contact **4.1%** (chi-square p < 0.001) |
| 6 | Timing beats volume | March **52.0%** (477 customers) vs May **6.7%** (13,766 customers) |
| 7 | Balance signals intent | Balance 1501–5000 converts **16.6%**; negative balance **6.9%** |
| 8 | Education and marital status matter | Tertiary **15.0%** vs primary 8.6%; single **14.9%** vs married 10.1% |
| 9 | Call duration is leakage, not a predictor | Correlation **0.395** — but known only *after* the call, so excluded from targeting |
| 10 | Targeting beats volume | High tier = 4.2% of customers at **53.5%** conversion |

Full answers with method and caveats: **[15 Business Questions & Answers](docs/business-questions-answers.md)**

## 📊 Dashboard — 5 Pages, 80 Visuals (Navy Gold Premium)

### 1. Campaign Overview
KPI cards, conversion by age group, customers by job, subscriptions by month, outcome donut, balance-group conversion, priority-tier subscriptions and job summary table.

![Campaign Overview](images/preview-v4-1-campaign-overview.png)

### 2. Customer Segments
Conversion by job, education, marital status and balance, segment tables and customer mix.

![Customer Segments](images/preview-v4-2-customer-segments.png)

### 3. When & How to Call
Conversion by month, contact type, previous campaign outcome and number of calls — timing and channel strategy.

![When and How to Call](images/preview-v4-3-when-and-how-to-call.png)

### 4. Priority Targeting
Pre-call priority score tiers, capture analysis and the priority-score conversion curve.

![Priority Targeting](images/preview-v4-4-priority-targeting.png)

### 5. Conclusion & Recommendations
Findings, recommended calling strategy and honest limitations.

![Conclusion and Recommendations](images/preview-v4-5-conclusion-and-recommendations.png)

> Preview images are renders from the cleaned data. The PBIX was verified opening in Power BI Desktop with all 5 pages on 30 Dec 2026.

## 🎯 Priority Score (Pre-Call Targeting)

Built only from information known **before** the call — call duration is deliberately excluded (leakage):

| Signal | Points |
|---|---|
| Previous campaign outcome = success | +3 |
| Job = student or retired | +2 |
| Age group 18–25 or 65+ | +2 |
| Contact = cellular | +1 |
| Balance > 1500 | +1 |
| Education = tertiary | +1 |

| Tier | Score | Customers | Share | Conversion | Subscriptions captured |
|---|---|---|---|---|---|
| 🔴 High | 5–10 | 1,893 | 4.2% | **53.5%** | 1,012 (19.1%) |
| 🟡 Medium | 3–4 | 5,313 | 11.8% | **21.6%** | 1,146 (21.7%) |
| ⚪ Low | 0–2 | 38,005 | 84.1% | 8.2% | 3,131 (59.2%) |

**High + Medium = 15.9% of customers capturing 40.8% of subscriptions** at 29.9% combined conversion. This is an **in-sample backtest estimate**, not a guaranteed future result.

## 🛠️ Tools & Methods

- **Python (Pandas, NumPy, Matplotlib)** — loading, data-quality checks, cleaning, segmentation, EDA, priority scoring (Google Colab)
- **SQL (SQLite)** — GROUP BY / HAVING segment ranking, CTE + `RANK()` month ranking
- **Statistics (SciPy)** — correlation, Welch's t-test, chi-square test
- **Power BI (DAX, Power Query)** — 5-page, 80-visual Navy Gold Premium dashboard
- **Excel / Google Sheets** — validation and summaries

## 📁 Project Structure

```
Bank-Customer-Campaign-Deposit-Intelligence/
├── README.md
├── data/
│   └── bank_campaign_cleaned.csv        # 45,211 × 24 cleaned dataset
├── notebooks/
│   ├── 01_loading_cleaning_segments.ipynb
│   ├── 02_eda_conversion_analysis.ipynb
│   ├── 03_sql_statistics.ipynb
│   └── 04_priority_score.ipynb
├── sql/
│   └── sql_queries.sql
├── docs/
│   ├── business-questions-answers.md    # 15 business Q&A
│   └── data_dictionary.md
├── powerbi/
│   ├── Bank_Customer_Campaign_Deposit_Intelligence_Dashboard.pbix
│   └── DAX_Measures.dax
└── images/
    └── preview-v4-*.png                 # 5 dashboard page previews
```

## ▶️ How to Open the Dashboard

1. Download `powerbi/Bank_Customer_Campaign_Deposit_Intelligence_Dashboard.pbix`
2. Open it in **Power BI Desktop** (data is embedded — no refresh needed)
3. Explore the 5 pages using the tabs at the bottom
4. Optional: add the measures from `powerbi/DAX_Measures.dax` via **Modelling → New measure** (paste one at a time; format Conversion % as Percentage)

To rebuild from scratch: run the notebooks in order (01 → 04), or load `data/bank_campaign_cleaned.csv` into Power BI via **Get data → Text/CSV**.

## 📚 Data Source

[UCI Machine Learning Repository — Bank Marketing dataset](https://archive.ics.uci.edu/dataset/222/bank+marketing) (`bank-full.csv`): direct phone marketing campaigns of a Portuguese banking institution, **May 2008 – November 2010**, 45,211 customers, 17 original attributes. Target: subscribed to a term deposit (`y`).

## ⚠️ Honest Limitations

- Data is from **2008–2010, one Portuguese bank** — behaviour and channels have changed; treat findings as method demonstration, not current market truth.
- **Call duration is excluded from targeting** because it is only known after the call (target leakage), despite its 0.395 correlation.
- Priority-tier capture (40.8%) is an **in-sample backtest** on the same data used to design the score — real-world capture will be lower.
- Top conversion months (Mar 52.0%, Dec 46.7%) rest on **small customer counts** (477 and 214) — read with volume, not rate alone.
- `unknown` values are large for contact (28.8%) and previous outcome (81.7%); they are kept as their own category, not imputed.
- Dashboard previews are data renders; colours inside Power BI are solid approximations of the preview styling.

## 👨‍💻 Author

**Jagan Ambati** — Data Analyst, Hyderabad, India
SQL · Python · Power BI · Excel · Tableau · Statistics

[Portfolio](https://bucolic-bavarois-e06cf7.netlify.app) · [LinkedIn](https://www.linkedin.com/in/ambati-jagan2002) · [GitHub](https://github.com/Ambati4422)
