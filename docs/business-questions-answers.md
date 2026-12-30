# 15 Business Questions & Answers

**Bank Customer Campaign & Deposit Intelligence** — UCI Bank Marketing data, 45,211 customers, 5,289 subscribed (11.7% conversion), Portuguese bank phone campaigns, May 2008 – November 2010.

---

### Q1. What is the overall campaign conversion, and is it good?
**11.7%** (5,289 of 45,211 customers subscribed). As a blanket phone campaign it is inefficient: 88.3% of calls produced nothing. The opportunity is not more calls — it is better targeting, because identifiable segments convert at 3–5× the average.

### Q2. Which age groups convert best?
Conversion is **U-shaped**: 65+ converts at **42.6%** (751 customers), 18–25 at **24.0%** (1,336), 56–65 at 14.1%, 26–35 at 12.0%, while the core working ages 36–45 and 46–55 convert at only **9.4%** each. Retirees have savings and time; young customers are early savers. Mid-career customers are the hardest sell.

### Q3. Which jobs should the bank prioritise?
**Students (28.7%, 938 customers)** and **retired customers (22.8%, 2,264)** convert best, followed by unemployed (15.5%) and management (13.8%). **Blue-collar customers are the weakest segment at 7.3%** despite being the largest group (9,732) — heavy calling there burns agent time.

### Q4. Does education matter?
Yes. Tertiary-educated customers convert at **15.0%** (13,301 customers), secondary at 10.6%, primary at **8.6%**. Unknown education (4.1% of records) converts at 13.6% and is kept as its own category.

### Q5. Does marital status matter?
Single customers convert at **14.9%**, divorced at 11.9%, married at **10.1%**. Single customers likely have more disposable income and fewer joint-decision frictions for locking money into a term deposit.

### Q6. Does account balance predict subscription?
Yes, moderately. Balance **1501–5000 converts at 16.6%** and 5000+ at 15.5%, versus 0–500 at 10.3% and **negative balance at 6.9%**. Customers with money already in the bank are the natural term-deposit buyers; overdrawn customers should be deprioritised.

### Q7. When is the best time to run the campaign?
By rate, **March (52.0%)**, December (46.7%), September (46.5%) and October (43.8%) — but these months had tiny volumes (477, 214, 579, 738 customers). **May had the largest volume (13,766 customers) and the worst conversion (6.7%)**. Lesson: small, well-targeted waves beat mass calling; do not scale March's rate expectation to May's volume.

### Q8. Which contact channel works best?
**Cellular: 14.9%** (29,285 customers). Telephone: 13.4%. **Unknown contact: only 4.1%** (13,020 customers, 28.8% of the base). Fixing missing contact data is itself a conversion lever — a chi-square test confirms contact type vs subscription is significant at **p < 0.001**.

### Q9. How valuable is previous campaign history?
It is the single strongest pre-call signal. Customers whose previous campaign outcome was **success convert at 64.7%** (1,511 customers), versus other 16.7%, failure 12.6% and unknown/never-contacted 9.2%. Past buyers are future buyers — they should be called first, every campaign.

### Q10. How many calls should an agent make per customer?
Fewer. Conversion falls monotonically: **1st call 14.6%**, 2nd–3rd calls 11.2%, 4–5 calls 8.6%, **6+ calls 5.8%**. Cap attempts at 2–3 per customer per campaign and reallocate agent time to fresh high-priority customers.

### Q11. What is the single best customer segment?
**Age 65+ and retired: 44.4% conversion** (635 customers), found with SQL `GROUP BY age_group, job HAVING COUNT(*) >= 200`. Next: **18–25 students at 36.1%** (410), then 26–35 students at 22.4%. These two segments alone justify a dedicated campaign wave.

### Q12. What correlates most with subscribing — and why can't we use it?
**Call duration (r = 0.395)** — but duration is only known *after* the call ends, so using it for targeting is **target leakage**. It is excluded from the priority score. Usable pre-call correlations are weaker: previous contacts (0.093), balance (0.053), age (0.025), and campaign call count is negative (−0.073), confirming Q10.

### Q13. Do subscribers really hold higher balances?
Yes — statistically significant. Average balance is **1,804 for subscribers vs 1,304 for non-subscribers**; Welch's t-test **p < 0.001**. The difference is real, though balance alone is a weak classifier (r = 0.053), so it is used as one signal among several.

### Q14. How well does the priority score work?
The pre-call score (previous success +3; student/retired +2; age 18–25/65+ +2; cellular +1; balance >1500 +1; tertiary +1) splits customers into High (5–10), Medium (3–4) and Low (0–2):
- **High: 1,893 customers (4.2%) → 53.5% conversion**, 1,012 subscriptions
- **Medium: 5,313 (11.8%) → 21.6%**, 1,146 subscriptions
- **Low: 38,005 (84.1%) → 8.2%**, 3,131 subscriptions

Calling only **High + Medium (15.9% of customers)** captures **40.8% of all subscriptions** at 29.9% combined conversion. This is an **in-sample backtest estimate** — expect lower capture on fresh data.

### Q15. What should the bank do next campaign?
1. **Call in priority order**: previous-success customers, 65+ retired, students, then High/Medium tiers — before any mass wave.
2. **Cap attempts at 2–3 calls** per customer; stop burning agent hours on 6+ call chases (5.8%).
3. **Fix contact data**: 28.8% unknown contact converts at 4.1% — collect mobile numbers at every touchpoint.
4. **Run smaller targeted waves** in strong months instead of May-style mass calling (6.7%).
5. **Deprioritise** negative-balance and blue-collar mass segments; use cheaper digital channels there.
6. **Validate the score out-of-sample** on the next campaign before trusting the 40.8% capture figure.

**Limitations:** 2008–2010 data from one Portuguese bank; duration leakage excluded by design; top-month rates rest on small counts; priority capture is an in-sample backtest, not a guarantee.
