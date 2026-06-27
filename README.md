<div align="center">

# 🧑‍💼 HR Employee Attrition Analysis
### *Why Do Good Employees Leave — And Who's Leaving Next?*

[![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)](.)
[![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=flat-square&logo=microsoft-sql-server&logoColor=white)](.)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)](.)

`1,470 Employees Analyzed` · `153 High-Risk Employees Flagged` · `5 Strategic Recommendations`

</div>

---

## 🎯 Why This Project Exists

Every company loses good people. The expensive part isn't the resignation — it's **not seeing it coming.**

This project builds a complete attrition-analysis pipeline to answer the three questions every HR leadership team asks after losing a strong performer:

| | |
|---|---|
| 🔎 | **Who** is most likely to leave next? |
| 📊 | **What** factors are driving them out? |
| 💰 | **What** will it cost us if we don't act? |

---

## 🧱 How This Was Built

```
   RAW DATA               PYTHON                   SQL                   POWER BI
┌─────────────┐      ┌─────────────┐      ┌─────────────────┐      ┌─────────────────┐
│  1,470 rows │  →   │  Cleaning   │  →   │  CTEs · CASE     │  →   │  Interactive    │
│  35 columns │      │  + EDA      │      │  Window Funcs    │      │  Dashboard      │
└─────────────┘      └─────────────┘      └─────────────────┘      └─────────────────┘
```

> **Note on tooling:** Window functions (`RANK`, `DENSE_RANK`, `ROW_NUMBER`) and a correlated subquery were used in SQL to demonstrate analysis beyond basic aggregation — ranking top earners per department and identifying above-average performers.

---

## 📂 The Dataset

<table>
<tr><td><b>Source</b></td><td>IBM HR Analytics Employee Attrition Dataset (Kaggle)</td></tr>
<tr><td><b>Employees</b></td><td>1,470</td></tr>
<tr><td><b>Attrition (Yes)</b></td><td>237 employees (16.12%)</td></tr>
<tr><td><b>Cleaning</b></td><td>Zero nulls, zero duplicates after processing</td></tr>
</table>

---

## 🔍 The Five Findings That Matter

### 1. OverTime triples your flight risk

```
No OverTime   ▓▓▓▓▓▓▓▓▓▓                                  10.44%
OverTime      ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓             30.53%
```

### 2. Sales is your highest-risk department

| Department | Attrition Rate |
|---|:---:|
| 🔴 Sales | **20.63%** |
| 🟠 Human Resources | 19.05% |
| 🟢 Research & Development | 13.84% |

### 3. Unhappy employees leave at double the rate

```
Satisfaction 1 (lowest)   ████████████████████████  22.84%
Satisfaction 2            █████████████████          16.43%
Satisfaction 3            █████████████████          16.52%
Satisfaction 4 (highest)  ███████████                11.33%
```

### 4. Pay below $5K/month = double the churn risk

| Salary Tier | Attrition Rate |
|---|:---:|
| 🔴 Low (&lt;$5,000) | **22%** |
| 🟡 Medium ($5K–$10K) | 11% |
| 🟢 High (&gt;$10,000) | 9% |

### 5. 153 employees sit in the danger zone right now

> Employees who **both** work OverTime **and** report low satisfaction (≤2) form a distinct high-risk cluster — **153 people, or 10.4% of the entire workforce** — who deserve immediate, individual HR attention before broader policy changes even take effect.

---

## 💡 What Should Actually Happen Next

<table>
<tr>
<th>#</th><th>Action</th><th>Why It Matters</th>
</tr>
<tr>
<td>1</td>
<td>Cap & compensate OverTime hours</td>
<td>Single biggest churn lever — 3x effect</td>
</tr>
<tr>
<td>2</td>
<td>Audit Sales team workload & commission structure</td>
<td>Highest-risk department by a clear margin</td>
</tr>
<tr>
<td>3</td>
<td>Quarterly satisfaction pulse surveys + manager coaching</td>
<td>Satisfaction is a leading, fixable indicator</td>
</tr>
<tr>
<td>4</td>
<td>Benchmark and adjust entry-level compensation</td>
<td>Low pay tier shows 2x attrition vs. high pay</td>
</tr>
<tr>
<td>5</td>
<td>Launch a "High-Risk Watchlist" for the 153 flagged employees</td>
<td>Immediate, targeted retention — highest ROI action</td>
</tr>
</table>

*Full breakdown with root causes and projected impact in [`HR_Attrition_Business_Recommendations.txt`](./HR_Attrition_Business_Recommendations.txt)*

---

## 📸 Dashboard

![HR Attrition Dashboard](HR_Attrition_dashboard_preview.png)

**Built with:** 4 dynamic KPI cards · department & overtime comparison charts · salary-tier breakdown table · job-satisfaction trend line · cross-filtering slicers for Department and OverTime

---

## 🗂️ Repository Contents

```
HR-Attrition-Analysis/
│
├── HR_attrition_cleaned.csv                      cleaned, analysis-ready dataset
├── HR_attrition_cleaned_csv___EDA.ipynb          Python cleaning + EDA notebook
├── HR_attrition_modeling.sql                     SQL queries (CTEs, window functions, CASE)
├── HR_Attrition_dashboard.pbix                   Power BI dashboard file
├── HR_Attrition_dashboard_preview.png            dashboard screenshot
├── HR_Attrition_Business_Recommendations.txt     insights & recommendations
└── README.md                                     you are here
```

---

## 🛠️ Skills Demonstrated

`Data Cleaning` `EDA` `Statistical Visualization` `SQL CTEs` `Window Functions` `Correlated Subqueries` `CASE-based Segmentation` `DAX Measures` `Calculated Columns` `Dashboard Storytelling` `HR Analytics` `Strategic Recommendations`

---

## 👩‍💻 About Me

**Supriya Dixit** — Aspiring Data Analyst
Finding the story hiding inside the spreadsheet.


<div align="center">

⭐ **Found this useful? A star helps more than you'd think.** ⭐

</div>
