# Bank Marketing Campaign Optimization — SQL Portfolio

## Executive Summary

This portfolio analyzes telemarketing campaign data across **45,211 banking clients** (5,289 total sign-ups; **~11.70% baseline conversion rate**) from a Portuguese retail banking institution to evaluate outbound call diminishing returns, identify high-converting demographic segments, and optimize follow-up call caps[span_0](start_span)[span_0](end_span)[span_1](start_span)[span_1](end_span)[span_2](start_span)[span_2](end_span).

**Three headline findings emerged:**

1. **Outbound conversions peak on Call 1 and drop sharply after Call 3.** Call 1 converts at **14.60%** (2,561 / 17,544)[span_3](start_span)[span_3](end_span), while Calls 2 and 3 sit right around baseline at **11.20%** each[span_4](start_span)[span_4](end_span), followed by a steady slide to **9.00%** on Call 4 and **7.90%** on Call 5[span_5](start_span)[span_5](end_span). Together, Calls 1–3 drive **4,580 sign-ups** across the call counts with sign-ups in this export[span_6](start_span)[span_6](end_span).

2. **Age and occupation strongly shape conversion.** Older (`65+`) and younger (`18–24`) cohorts—especially `retired` (`65+` at **43.60%**, n=675)[span_7](start_span)[span_7](end_span) and `student` (`18–24` at **35.80%**, n=327)[span_8](start_span)[span_8](end_span)—outperform the **11.70%** baseline by wide margins, whereas high-volume middle-aged `blue-collar` segments (`35–44` at **6.30%**, n=3,486[span_9](start_span)[span_9](end_span); `45–54` at **6.50%**, n=2,401[span_10](start_span)[span_10](end_span)) convert well below average.

3. **Call persistence varies sharply by age bracket.** Clients aged `65+` stay well above baseline even at `4–5 calls` (**32.40%**) and `6+ calls` (**29.60%**)[span_11](start_span)[span_11](end_span), and `18–24` remains above baseline across all tiers[span_12](start_span)[span_12](end_span), whereas `25–34` drops below baseline after Call 3 (**8.70%** at `4–5 calls`)[span_13](start_span)[span_13](end_span) and `35–44` starts below baseline on Call 1 (**11.50%**)[span_14](start_span)[span_14](end_span).

All analysis was conducted in **PostgreSQL 17**, with visualizations built in **Python (Pandas, Matplotlib)**. This project demonstrates the analytical rigor, segmentation judgment, and business communication skills required for Marketing Data Analyst and Business Intelligence Analyst roles.

---

## Overview

This project analyzes direct telemarketing campaign records for a Portuguese banking institution offering term deposit subscriptions. The analysis translates core campaign efficiency questions into structured PostgreSQL queries and actionable outbound call-pacing recommendations.

**Data Source:** UCI Machine Learning Repository — *Bank Marketing Dataset* (`bank-full.csv`), originally compiled and donated by Sérgio Moro, Paulo Cortez, and Paulo Rita (2014).

**Scope & Target Metric:** 45,211 client contact records spanning ages 18 to 95 and campaign call counts from 1 to 63, evaluated using term deposit subscription (`sign_ups = 'yes'`) and conversion rate (`no_of_sign_ups / total_clients × 100`).

---

## Business Questions

1. **Campaign Call Diminishing Returns:** How do sign-up counts, client volume, and conversion rates behave across individual campaign call numbers?[span_15](start_span)[span_15](end_span)
2. **High-Converting Job × Age Segments:** Which `job` and `age_bracket` combinations achieve the highest sign-up rates—and which high-volume segments underperform?[span_16](start_span)[span_16](end_span)
3. **Age Bracket Call Persistence:** How do sign-up rates hold up across five call tiers (`1 call`, `2 calls`, `3 calls`, `4-5 calls`, `6+ calls`) for each age bracket?[span_17](start_span)[span_17](end_span)

---

## Analysis Approach

### 1. Campaign Call Diminishing Returns

**Methodology:** Aggregated sign-ups (`COUNT(*) FILTER (WHERE sign_ups = 'yes')`), total clients (`COUNT(*)`), and conversion rate (%) grouped by `campaign` call count[span_18](start_span)[span_18](end_span).

**Visualization:**
![Campaign Call Diminishing Returns](visualizations/q1_campaign_call_diminishing_returns.png)

**Key Findings:**
- **Call 1** delivers **14.60%** conversion (2,561 / 17,544 clients)[span_19](start_span)[span_19](end_span), generating nearly half of all sign-ups in the non-zero call export and sitting well above the **~11.70%** baseline.
- **Calls 2 and 3** both convert at **11.20%** (1,401 / 12,505 and 618 / 5,521)[span_20](start_span)[span_20](end_span), sitting just under the campaign average before efficiency erodes.
- **Calls 4 to 6** drop to **9.00%**, **7.90%**, and **7.10%**[span_21](start_span)[span_21](end_span); higher call counts show noisy spikes (e.g., Call 17 at **8.70%**, n=69[span_22](start_span)[span_22](end_span); Call 32 at **11.10%**, n=9[span_23](start_span)[span_23](end_span)) driven by small sample sizes.

**Business Insight:**
Treating later follow-up calls like early attempts wastes agent talk time on lower-yield dials. Setting a default outbound cap around **3 calls** protects dialer capacity for fresh leads and higher-converting segments[span_24](start_span)[span_24](end_span).

---

### 2. High-Converting Job × Age Segments

**Methodology:** Bucketed `age` into six brackets (`18-24`, `25-34`, `35-44`, `45-54`, `55-64`, `65+`) and calculated sign-ups, client volume, and conversion rate (%) by `job` and `age_bracket`[span_25](start_span)[span_25](end_span).

**Visualization:**
![Job x Age Conversion Heatmap](visualizations/q2_job_age_conversion_heatmap.png)

**Key Findings:**
- Strongest high-volume cohorts include **`retired` (`65+`)** at **43.60%** (294 / 675)[span_26](start_span)[span_26](end_span), **`student` (`18-24`)** at **35.80%** (117 / 327)[span_27](start_span)[span_27](end_span), **`student` (`25-34`)** at **24.60%** (135 / 549)[span_28](start_span)[span_28](end_span), and **`management` (`25-34`)** at **15.50%** (485 / 3,131)[span_29](start_span)[span_29](end_span)—combining strong conversion with substantial volume.
- Several top percentage rows have very small denominators—such as **`self-employed` (`65+`)** at **62.50%** (5 / 8)[span_30](start_span)[span_30](end_span) and **`entrepreneur` (`65+`)** at **50.00%** (3 / 6)[span_31](start_span)[span_31](end_span).
- Large low-converting segments include **`blue-collar` (`35-44`)** at **6.30%** (221 / 3,486)[span_32](start_span)[span_32](end_span), **`blue-collar` (`45-54`)** at **6.50%** (156 / 2,401)[span_33](start_span)[span_33](end_span), and **`blue-collar` (`25-34`)** at **8.70%** (257 / 2,967)[span_34](start_span)[span_34](end_span)—representing 8,854 clients and 634 sign-ups (7.16% blended)[span_35](start_span)[span_35](end_span).

**Business Insight:**
Flat, untargeted call lists allow large low-converting cohorts to absorb heavy outreach while high-converting segments like `retired` (`65+`) and `student` (`18-24`) represent smaller slices of volume[span_36](start_span)[span_36](end_span). Prioritizing high-yield cohorts and tailoring term-deposit messaging by life stage can raise sign-ups per dial without increasing headcount.

---

### 3. Age Bracket Call Persistence

**Methodology:** Cross-tabulated `age_bracket` across five call tiers (`1 call`, `2 calls`, `3 calls`, `4-5 calls`, `6+ calls`) to compare conversion decay across age groups[span_37](start_span)[span_37](end_span).

**Visualization:**
![Age Bracket Call Persistence](visualizations/q3_age_bracket_call_persistence.png)

**Key Findings:**
- **`65+`** stays high across every tier: **45.10%** (`1 call`), **41.30%** (`2 calls`), **41.70%** (`3 calls`), **32.40%** (`4-5 calls`), and **29.60%** (`6+ calls`)[span_38](start_span)[span_38](end_span).
- **`18-24`** also stays above baseline across all tiers: **28.90%** (`1 call`), **25.40%** (`2 calls`), **16.00%** (`3 calls`), **26.00%** (`4-5 calls`, n=73), and **13.50%** (`6+ calls`, n=37)[span_39](start_span)[span_39](end_span).
- **`25-34`** holds above baseline through Call 3 (**14.70%**, **12.60%**, **12.20%**), then drops to **8.70%** (`4-5 calls`, 134 / 1,535) and **6.80%** (`6+ calls`, 85 / 1,258)[span_40](start_span)[span_40](end_span), while **`35-44`** starts at **11.50%** on Call 1 and falls to **5.70%** at `6+ calls`[span_41](start_span)[span_41](end_span).

**Business Insight:**
A single universal call cap either cuts off persistent, high-converting cohorts (`65+`, `18-24`) too early or keeps dialing lower-persistence working-age groups past the point of strong return[span_42](start_span)[span_42](end_span). Tiered call caps align agent effort with actual conversion persistence.

---

## Cross-Cutting Observation

Across all three analyses, **sample-size awareness (`n` vs. `%`)** is essential before shifting budget or dialer rules. Extreme call counts (such as Call 32 at 11.10%, n=9)[span_43](start_span)[span_43](end_span) and niche demographic intersections (such as `self-employed` `65+` at 62.50%, n=8)[span_44](start_span)[span_44](end_span) show high percentage variance due to small denominators. Operational decisions should anchor on high-volume segments (`n >= 100`) and treat small cells as directional signals rather than scalable growth levers.

---

## Strategic Recommendations

- **Set tiered call caps by age and persistence:** Cap standard retries around **3 calls** for `25-34` and keep follow-ups tight on `35-44` and `45-54` where conversion slips below baseline early, while allowing structured follow-ups for `65+` and `18-24` (subject to sample size and fatigue checks)[span_45](start_span)[span_45](end_span).
- **Reallocate outreach toward high-yield segments:** Increase prioritization for high-converting cohorts such as `retired` (`65+`) and `student` (`18-24`, `25-34`), and audit messaging or product fit on heavy-volume, low-converting groups like middle-aged `blue-collar` segments[span_46](start_span)[span_46](end_span).
- **Enforce volume thresholds in campaign reporting:** Pair every conversion rate with `total_clients` (`n`) in BI dashboards and set minimum client thresholds before reallocating campaign spend or agent capacity[span_47](start_span)[span_47](end_span)[span_48](start_span)[span_48](end_span)[span_49](start_span)[span_49](end_span).

---

## Technical Details

| Category | Details |
| :--- | :--- |
| Analysis Tool | PostgreSQL 17 |
| Visualization | Python (Pandas, Matplotlib) |
| Key Metrics | Sign-Ups, Total Clients, Sign-Up Rate (%), Call Tier Conversion |
| Dataset | Bank Marketing (`bank-full.csv`) |
| Records Analyzed | 45,211 clients across 3 structured SQL analyses |

---

## SQL Code Structure

All analysis queries are organized into modular SQL files inside `/sql_files`:

- `sql_files/01_campaign_call_diminishing_returns.sql` — Call-by-call conversion curve and volume breakdown[span_50](start_span)[span_50](end_span)
- `sql_files/02_job_age_segment_conversion.sql` — Demographic `Job × Age` conversion matrix[span_51](start_span)[span_51](end_span)
- `sql_files/03_age_bracket_call_persistence.sql` — Age-tier conversion decay across bucketed call counts[span_52](start_span)[span_52](end_span)

Each SQL file includes:
- Business question statement
- Methodology and bucketing logic
- Key assumptions documented
- Results interpretation

---

## Methodology Note

**Age Bracket Definitions:** Continuous client ages (18–95) were grouped into six brackets (`18-24`, `25-34`, `35-44`, `45-54`, `55-64`, `65+`) using PostgreSQL `CASE` expressions[span_53](start_span)[span_53](end_span)[span_54](start_span)[span_54](end_span).

**Call Tier Definitions:** For Question 3, raw `campaign` call counts were grouped into five tiers (`1 call`, `2 calls`, `3 calls`, `4-5 calls`, `6+ calls`) to reduce single-call noise in the upper tail[span_55](start_span)[span_55](end_span).

**Data Hygiene:** Raw `job` strings contain trailing whitespace padding (e.g., `"self-employed                 "`), which is standardized via `TRIM(job)` during visualization and downstream filtering[span_56](start_span)[span_56](end_span).

---

## Appropriate Use

This project is intended for:
- Outbound marketing campaign pacing and call-cap benchmarking
- Demographic segmentation analysis in retail banking
- SQL and Python data analytics portfolio demonstration

This project is **not** intended for:
- Predictive lead scoring without additional modeling (e.g., logistic regression or gradient boosting)
- Causal inference on call frequency, as `campaign` reflects observational total contacts rather than a randomized A/B test
- Individual credit or customer eligibility decisions

---

## Visualizations

All 3 visualizations are available in the `/visualizations` directory:

| Chart | File Name |
| :--- | :--- |
| Campaign Call Diminishing Returns | `q1_campaign_call_diminishing_returns.png` |
| Job × Age Conversion Heatmap | `q2_job_age_conversion_heatmap.png` |
| Age Bracket Call Persistence | `q3_age_bracket_call_persistence.png` |

---

*Built with PostgreSQL 17 and Python (Pandas, Matplotlib). All findings are based on the UCI Bank Marketing dataset (`bank-full.csv`) and are intended for analytical benchmarking and portfolio demonstration.*

*Data source: S. Moro, P. Cortez, and P. Rita. "A Data-Driven Approach to Predict the Success of Bank Telemarketing." Decision Support Systems, Elsevier, 62:22-31, June 2014 (UCI Machine Learning Repository).*
