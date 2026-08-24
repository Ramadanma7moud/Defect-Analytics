# 🏭 Manufacturing Defect Analytics

A three-layer data analytics project that takes 1,000 raw manufacturing defect
records and turns them into decision-ready insight — using **Python** for
exploration and modeling, **SQL** for aggregation, and **Power BI** for an
interactive executive dashboard.

<img width="1289" height="740" alt="Screenshot 2026-08-24 155223" src="https://github.com/user-attachments/assets/9d5d6734-aac6-4807-9252-6a0643a7a213" />


---

## 📌 Overview

| | |
|---|---|
| **Dataset** | 1,000 defect records (id, product, type, date, location, severity, inspection method, repair cost) |
| **Total repair cost** | ~$507.6K |
| **Average cost / defect** | ~$507.6 |
| **Stack** | Python (pandas, seaborn, scikit-learn) · MySQL · Power BI |

The goal of this project is to demonstrate a complete analytics workflow:
explore and model the data in Python, quantify it with SQL aggregation
queries, and present it through a live, filterable Power BI dashboard —
ending with a set of data-driven findings and recommendations.

---

## 🗂️ Repository Structure

```
.
├── defect_analysis.ipynb                  # Python: EDA, visualization, ML model
├── defect_analysis.sql                    # SQL: aggregation queries
├── Manufacturing_Defect_Analytics.pptx    # Full presentation / report
├── dashboard_screenshot.png               # Power BI dashboard export
└── README.md
```

---

## 🐍 1. Python Analysis

**Notebook:** [`defect_analysis.ipynb`](defect_analysis.ipynb)

Steps performed:

1. Load the dataset with `pandas` and parse `defect_date` into a proper
   datetime / `year_month` period.
2. Visualize defect distribution by type, and repair cost distribution by
   type and severity.
3. Encode categorical features and train a `RandomForestRegressor` to test
   whether repair cost can be predicted from defect type, location,
   severity, and inspection method.

**Model result:**

| Metric | Value |
|---|---|
| MAE | $259.34 |
| R² Score | -0.17 |

A negative R² means the model performs worse than simply predicting the
average cost for every record. This is a genuine finding, not a modeling
failure — it shows that defect type, location, severity, and inspection
method **do not** meaningfully explain repair cost on their own, and that
better predictors (labor hours, technician, parts cost) need to be captured.

---

## 🗄️ 2. SQL Analysis

**Script:** [`defect_analysis.sql`](defect_analysis.sql)

Three aggregation queries summarize the dataset from different angles:

<details>
<summary><b>Query 1 — Overall defect volume & repair spend</b></summary>

```sql
SELECT
    COUNT(defect_id)   AS total_defect,
    SUM(repair_cost)   AS total_repair_cost,
    AVG(repair_cost)   AS avg_repair_cost
FROM defects_data;
```

| total_defect | total_repair_cost | avg_repair_cost |
|---|---|---|
| 1,000 | $512,132.04 | $512.13 |

</details>

<details>
<summary><b>Query 2 — Cost & volume by defect type</b></summary>

```sql
SELECT
    defect_type,
    COUNT(defect_id)          AS defect_count,
    ROUND(AVG(repair_cost),2) AS avg_cost
FROM defects_data
GROUP BY defect_type
ORDER BY defect_count DESC;
```

| defect_type | defect_count | avg_cost |
|---|---|---|
| Structural | 352 | $497.03 |
| Functional | 339 | $517.04 |
| Cosmetic | 309 | $523.96 |

</details>

<details>
<summary><b>Query 3 — Cost by location & severity</b></summary>

```sql
SELECT
    defect_location,
    severity,
    COUNT(defect_id)  AS defect_count,
    SUM(repair_cost)  AS total_cost
FROM defects_data
GROUP BY defect_location, severity
ORDER BY defect_location, total_cost DESC;
```

| location | severity | count | total_cost |
|---|---|---|---|
| Surface | Minor | 128 | $67,461 |
| Surface | Critical | 115 | $61,365 |
| Component | Minor | 116 | $58,817 |
| Internal | Critical | 115 | $60,251 |

</details>

---

## 📊 3. Power BI Dashboard

An interactive dashboard built on top of the same dataset, with slicers for
`severity` and `defect_location`. It includes:

| Visual | What it shows |
|---|---|
| **KPI Cards** | Total defects (1K), total cost ($507.63K), average cost ($507.63) |
| **Cost & Count by Type** | Combo bar + line comparing repair cost and defect count per type |
| **Count by Severity** | Donut split: Minor 35.8% · Critical 33.3% · Moderate 30.9% |
| **Location × Severity** | Stacked bar showing where defects concentrate and at what severity |
| **Avg. Cost by Location** | Ranks Component ($533), Internal ($504), Surface ($487) |

A full screenshot of the dashboard is included as `dashboard_screenshot.png`.

---

## 🔎 Key Findings

1. **Structural defects dominate** — highest count (352) and a major share of total cost.
2. **Severity is evenly spread** — Critical defects make up a full third of all cases.
3. **Component defects cost the most per unit** — $533 average despite lower volume.
4. **Cost isn't explained by category alone** — the Random Forest model (R² = -0.17) shows type, location, and severity don't predict repair cost; the real cost drivers aren't in the dataset yet.

## ✅ Recommendations

- Prioritize root-cause review of **Structural** defects first.
- Set a cost-ceiling alert in Power BI at the **$533** Component average.
- Capture **labor hours, technician, and parts cost** per repair to enable a useful predictive model.
- Standardize a fixed **inspection-to-repair SLA** for Critical-severity defects.
- Automate a **scheduled refresh** of the Power BI dashboard.

---

## 🚀 Getting Started

```bash
# Clone the repo
git clone https://github.com/<your-username>/manufacturing-defect-analytics.git
cd manufacturing-defect-analytics

# Python environment
pip install pandas numpy matplotlib seaborn scikit-learn
jupyter notebook defect_analysis.ipynb

# SQL
mysql -u root -p < defect_analysis.sql
```

Open `Manufacturing_Defect_Analytics.pptx` for the full walkthrough report,
or `dashboard_screenshot.png` for a quick look at the Power BI dashboard.

