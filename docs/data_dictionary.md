# Data Dictionary

Source: UCI Bank Marketing (`bank-full.csv`), Portuguese bank phone campaigns, May 2008 – November 2010.
Cleaned file: `data/bank_campaign_cleaned.csv` — 45,211 rows × 24 columns (17 original + 7 engineered). No missing values, no duplicate rows; `unknown` kept as a category.

## Original columns

| Column | Type | Description |
|---|---|---|
| age | numeric | Customer age in years (avg 40.9) |
| job | categorical | Job type (management, technician, blue-collar, retired, student, …; unknown 0.6%) |
| marital | categorical | Marital status (married / single / divorced) |
| education | categorical | Education level (primary / secondary / tertiary / unknown 4.1%) |
| default | binary | Has credit in default? (yes/no) |
| balance | numeric | Average yearly account balance (avg 1,362; can be negative) |
| housing | binary | Has housing loan? (yes/no) |
| loan | binary | Has personal loan? (yes/no) |
| contact | categorical | Contact channel (cellular / telephone / unknown 28.8%) |
| day | numeric | Day of month of last contact |
| month | categorical | Month of last contact (jan–dec) |
| duration | numeric | Last call duration in seconds — **leakage: known only after the call, excluded from targeting** |
| campaign | numeric | Number of contacts in this campaign |
| pdays | numeric | Days since previous campaign contact (−1 = never) |
| previous | numeric | Number of contacts before this campaign |
| poutcome | categorical | Previous campaign outcome (success / failure / other / unknown 81.7%) |
| y | binary | **Target:** subscribed to term deposit? (yes 11.7% / no) |

## Engineered columns

| Column | Description |
|---|---|
| subscribed | 1 if y = yes, else 0 |
| age_group | 18-25 / 26-35 / 36-45 / 46-55 / 56-65 / 65+ |
| balance_group | Negative / 0-500 / 501-1500 / 1501-5000 / 5000+ |
| previously_contacted | True if previous > 0 |
| calls_group | 1 / 2 / 3 / 4-5 / 6+ (from campaign) |
| priority_score | Pre-call score 0–10 (see README) |
| priority_tier | High (5–10) / Medium (3–4) / Low (0–2) |
