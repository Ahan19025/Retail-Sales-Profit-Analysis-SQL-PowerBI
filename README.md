# Retail Sales & Profit Performance Analysis (SQL + Power BI)

## 📌 Business Problem
Retail leadership needed visibility into why strong overall sales were not translating into proportional profit across regions and product lines. This project evaluates overall profitability, identifies loss-making sub-categories, and examines discount impact to support pricing decisions.

## 🛠️ Tools & Skills Used
- **SQL (MySQL):** Aggregations, weighted profit margin calculations, `GROUP BY`, `CASE WHEN` discount tiering, root-cause filtering.
- **Power BI Desktop:** Power Query data checks, interactive KPI cards, cross-filtering slicers, dynamic data labels.
- **Dataset:** Sample Superstore retail dataset (`SampleSuperstore.csv`).

## 📊 Dashboard Preview
![Dashboard Preview](dashboard_preview.png)

## 🔍 Key Insights
- **Overall Performance:** **$2.30M** total sales, **$286.40K** total profit, and **38K** units sold (~**12.4%** overall profit margin).
- **Top Profit Drivers:** **Copiers ($56K)** and **Phones ($45K)** generate the highest profit across all sub-categories.
- **Loss-Making Products:** **Tables (-$18K)**, **Bookcases (-$3K)**, and **Supplies (-$1K)** are generating losses despite strong revenue in the Furniture category.
- **Regional Margin Gap:** The **Central** region shows a noticeably lower profit margin (**~7.9%** — $39.7K profit on $501.2K sales) compared to the overall average (**~12.4%**).

## 💡 Actionable Recommendations
1. **Cap Heavy Discounts:** Re-evaluate and limit heavy discounting on loss-making sub-categories (*Tables* and *Bookcases*) where margin erodes rapidly.
2. **Audit Central Region:** Review shipping costs, product mix, and discount policies specifically in the Central region to bring margins closer to the company average.
3. **Double Down on Winners:** Prioritize inventory and promotional campaigns around high-margin tech sub-categories (*Copiers*, *Phones*, *Accessories*).

## 📂 Repository Contents
- `SampleSuperstore.csv` — Raw dataset used for analysis.
- `superstore_analysis.sql` — 4 business-focused SQL queries (KPIs, Regional margin, Loss makers, Discount tiers).
- `Sales_Mini_Dashboard.pbix` — Interactive Power BI Desktop report.
- `dashboard_preview.png` — Static snapshot of the dashboard.
