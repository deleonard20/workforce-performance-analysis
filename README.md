# 🏢 Workforce Performance Analysis
### People Analytics Project — Worklytics Inc.

![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![PowerBI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=powerbi&logoColor=black)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## 📌 Project Overview

This project analyzes workforce performance at Worklytics Inc., a business process outsourcing company operating across 9 departments. With only **39.8% High Performers** **40.2 percentage points below** the 80% industry benchmark for healthy organizations, the company is losing an estimated **Rp 1.8 B annually**.

This analysis identifies the root causes of underperformance and delivers actionable recommendations projected to increase High Performers from **39.8% to 59.8% within 6 months**, potentially saving **Rp 601 M annually**.

---

## ❓ Problem Statement

Worklytics is experiencing stagnant workforce performance with only 39.8% High Performers, which is 40.2 points below the healthy benchmark of 80%, resulting in high recruitment costs and productivity loss. Stakeholders require data driven insights to identify root causes and implement targeted performance improvement strategies.

---

## 🎯 SMART Objective

To increase the percentage of High Performers from **39.8% to 59.8% within 6 months** by optimizing compensation structure and implementing role-specific training, monitored via a real-time Power BI dashboard.

---

## 🔍 Key Findings

| # | Finding | Impact |
|---|---------|--------|
| 1 | **Compensation is the primary driver**  High Performers earn 21% more than Low Performers ($7,150 vs $5,910) | r = 0.51 (only significant correlation) |
| 2 | **Underperformance is systemic**  60% Low Performers across ALL 9 departments with only 1.15% variance | Company wide issue, not departmental |
| 3 | **Training misalignment**  High & Low Performers receive nearly identical training hours (49.55 vs 49.48) | Quantity ≠ effectiveness |

---

## 💡 Recommendations

**1. Implement Performance-Based Compensation Framework**
- Conduct comprehensive salary benchmarking review against industry standards
- Implement transparent performance based compensation with clear salary progression milestones
- Communicate openly how performance translates into salary growth

**2. Address Systemic Organizational Issues**
- Conduct enterprise wide diagnostic via cross-departmental focus groups and 1 on 1 sessions
- Establish Executive Performance Task Force to oversee company wide intervention strategies
- Pilot interventions with 2 departments first, validate via dashboard, then scale company wide

**3. Redesign Training for Effectiveness**
- Conduct training effectiveness audit to identify programs that actually correlate with performance improvement
- Redesign curriculum around role specific competencies tied to salary progression
- Implement competency-based milestones employees advance only when skill mastery is demonstrated

---

## 💰 Business Impact

| Metric | Value |
|--------|-------|
| Current Low Performer rate | 60.2% (60,132 employees) |
| Average productivity loss per Low Performer annually | Rp 30 M |
| Current annual cost at 60% Low Performer rate | Rp 1.8 B |
| Projected annual cost at 40% Low Performer target | Rp 1.2 B |
| **Projected annual savings** | **Rp 601 M** |

*(calculated as lost output + quality issues + rework costs)*

---

## 🛠 Tools & Methodology

| Stage | Tool | Activity |
|-------|------|----------|
| Data Exploration | Python | Row count, distribution, missing values, correlation analysis |
| Data Cleaning | Python | Validate quality, drop corrupted columns |
| Deep Dive Analysis | MySQL + Python | Performance distribution, quantitative factors, salary gap |
| Dashboard | Power BI | KPI monitoring dashboard with 5 visuals + 4 KPI cards |

---

## 📊 Analysis Deep Dive

### Quantitative Factors Analysis

| Factor | High Performer | Low Performer | Difference | Significant? |
|--------|---------------|---------------|------------|--------------|
| Training Hours | 49.55 | 49.48 | 0.07 | ❌ No |
| Work Hours/Week | 44.91 | 44.99 | −0.08 | ❌ No |
| Overtime Hours | 14.49 | 14.53 | −0.04 | ❌ No |
| Sick Days | 7.01 | 7.01 | 0.00 | ❌ No |
| Satisfaction Score | 3.00 | 3.00 | 0.00 | ❌ No |
| Promotions | 0.99 | 1.00 | −0.01 | ❌ No |

**Critical Insight:** If hours, training, and satisfaction don't differentiate performance what does? This finding directs us to investigate **compensation structure**, where the answer was found.

---

### Correlation Analysis

Only **Monthly Salary** shows significant correlation with Performance Score:

| Variable | Correlation (r) |
|----------|----------------|
| Monthly Salary | **0.51** ✅ |
| Work Hours | −0.01 |
| Overtime | 0.00 |
| Training | 0.00 |
| Sick Days | 0.00 |
| Satisfaction | 0.00 |
| Promotions | 0.00 |
| Years at Company | 0.00 |

**Interpretation:** After eliminating training, hours, satisfaction, and tenure as significant factors, **compensation emerges as the primary lever** for performance improvement.

---

### Salary Gap by Department

**Average Monthly Salary:**
- **High Performers:** $7,150 (range: $4,900–$9,000)
- **Low Performers:** $5,910 (range: $3,850–$7,800)
- **Gap:** ~21% ($1,237 average difference)

**Key Insight:** The salary gap is **consistent across ALL 9 departments** (variance only 1.15%), confirming this is a **structural salary ceiling** rather than a department-specific issue.

---

## 📊 Dashboard Preview

![Dashboard](assets/dashboard_screenshot.png)

> Real-time performance monitoring dashboard tracking High/Low Performer rates across departments and salary bands, with 4 KPI cards and 5 interactive visuals.

**Dashboard Features:**
- **4 KPI Cards:** Total Employees, High Performer %, Low Performer %, Salary Gap
- **5 Visualizations:**
  - Performance by Department (with 59.8% target reference line)
  - Salary Gap by Department (High vs Low comparison)
  - Performance by Salary Band (shows positive correlation)
  - Training Hours by Performance
  - Interactive slicers (Department + Performance Category)

---

## 📁 Dataset

**Source:** Kaggle — [Employee Performance and Productivity Data](https://www.kaggle.com/datasets/mexwell/employee-performance-and-productivity-data)

**Records:** 100,000 employees  
**Tables:** 
- `employee_profile.csv` — Demographics & salary data
- `employee_workload.csv` — Performance scores, training, work hours

**Key Variables:**
- Performance Score (1–5, where 4–5 = High Performer)
- Monthly Salary (USD)
- Training Hours, Work Hours, Overtime Hours
- Sick Days, Satisfaction Score, Promotions, Years at Company

---

## 🎯 6-Month Implementation Roadmap

**Phase 1: Implement (Month 1–2)**
- Salary benchmarking review
- Diagnostic focus groups
- Training effectiveness audit

**Phase 2: Monitor (Month 3–4)**
- Track performance via dashboard
- Identify early warning signals
- Pilot department validation

**Phase 3: Evaluate (Month 5–6)**
- Measure progress vs 59.8% target
- Adjust strategies if needed
- Report ROI to stakeholders

---

## 🔗 Connect

**Deleonard Simanjorang**  
Data Analyst | People Analytics Enthusiast

📧 deleonard20@gmail.com  
💼 [LinkedIn](https://www.linkedin.com/in/deleonard-simanjorang)  
📱 WhatsApp: +62 812 4154 4992

---

**⭐ If you found this analysis helpful, please consider starring this repository!**
