# SaaS Revenue Retention & Churn Analytics 📊

## Project Overview
This project analyzes customer churn and revenue loss for a B2B SaaS company using SQL Server and Power BI.

I built an end-to-end analytics solution to identify high-risk customers, measure churn rate, and estimate potential revenue recovery. The analysis revealed a **37.8% churn rate** and identified a **$2.7M potential revenue recovery opportunity**.

---

## Problem Statement
SaaS businesses often struggle to identify:
- Which customers are at risk of churning  
- How much revenue is being lost  
- What impact retention strategies can have  

This project aims to solve these problems using data-driven insights.

---

## Technical Stack
- **SQL Server** – Data modeling, transformations, window functions  
- **Power BI** – Dashboard & visualization  
- **DAX** – Measures, KPIs, churn calculations  
- **Analysis** – Trend analysis, churn segmentation, what-if simulation  

---

## How I Built This
1. Created a structured dataset in SQL Server  
2. Built a `vw_RevenueRisk` view using **LAG()** to track month-over-month revenue changes  
3. Defined churn logic using DAX (customers with zero revenue)  
4. Built an interactive Power BI dashboard with:
   - Revenue loss analysis  
   - Churn rate KPI  
   - Industry & plan segmentation  
   - What-if simulation for recovery  

---

## Key Features
- Churn Rate Calculation (37.8%)
- Revenue Loss Tracking ($4.4M)
- Industry & Plan Tier Segmentation
- What-If Simulation for Revenue Recovery

---

## Dashboard Preview
![SaaS Churn Dashboard](dashboard_preview.jpg)

---

## Key Insights
- FinTech and DevTools show the highest revenue loss  
- Revenue decline trend is consistent across industries  
- Lower-tier plans have higher churn risk  
- A 60% churn recovery could save ~$2.7M  

---

## Repository Structure
- `/SQL` – Data setup and view creation  
- `/PowerBI` – `.pbix` dashboard file  
- `/images` – Dashboard screenshots  

---

## What I Learned
- How to define churn using business logic  
- Building end-to-end BI pipelines (SQL → Power BI)  
- Translating data into actionable insights  
