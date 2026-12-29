# Sales & Profitability Dashboard

**Personal project by Gemeni Kannaa** — built with sample/dummy data only. No company data.

## Problem
Sales teams need to see which products and regions make profit — not just revenue — and where margin is leaking.

## Tools
SQL Server (schema + analysis queries), Power BI (DAX measures), Advanced Excel (live-formula dashboard), CSV sample data.

## KPIs
Total Revenue • Total Profit • Profit Margin % • Orders • Avg Order Value • Margin by Product/Region

## What I built
- Cleaned sales, product and customer-channel data in Excel (280 sample sales); SQL queries join/aggregate revenue and profit margin.
- Power BI-ready DAX measures for revenue, profit and margin %.
- Excel dashboard with live formulas (SUMIF/COUNTIF), conditional formatting and charts.

## Key insights (from sample data)
- High-revenue products are not always high-margin; margin % by product/region finds low-margin areas.
- Discount impact is visible by comparing revenue vs profit by channel.

## How to run
1. Excel: open `excel/Sales_Profitability_Dashboard.xlsx` — KPIs update from the Data sheet.
2. SQL Server: run `sql/01_schema.sql`, import `data/sales_sample.csv`, then `sql/03_analysis_queries.sql`.
3. Power BI: import the CSV/SQL table and add measures from `dax_measures.txt`.

## Screenshots
Add dashboard screenshots here after opening the Excel file / building the Power BI report (KPI cards, Revenue by Product, Profit by Region).
