# Order Fulfillment & SLA Dashboard

**Personal project by Gemeni Kannaa** — built with sample/dummy data only. No company data.

## Problem
Order teams need to quickly see which orders are delayed, which region is missing SLA, and which orders need action first.

## Tools
SQL Server (schema + analysis queries), Power BI (DAX measures), Advanced Excel (live-formula dashboard), CSV sample data.

## KPIs
Total Orders • Delayed Orders • SLA % (On-Time) • Total Order Value • Avg Delay Days • SLA by Region

## What I built
- Loaded sample order data (240 orders) into SQL Server; used SQL to calculate order value, delayed orders and on-time shipment status.
- Power BI-ready DAX measures for total orders, delayed orders and SLA %.
- Excel dashboard with live formulas (COUNTIF/COUNTIFS/SUMIF), conditional formatting and charts; filter `Status = Delayed` for the action list.

## Key insights (from sample data)
- SLA % by region shows where fulfilment support is needed first.
- Delayed-order action list sorts by delay days and order value, so high-value late orders are handled first.

## How to run
1. Excel: open `excel/Order_Fulfillment_SLA_Dashboard.xlsx` — KPIs update from the Data sheet.
2. SQL Server: run `sql/01_schema.sql`, import `data/orders_sample.csv`, then `sql/03_analysis_queries.sql`.
3. Power BI: import the CSV/SQL table and add measures from `dax_measures.txt`.

## Screenshots
Add dashboard screenshots here after opening the Excel file / building the Power BI report (KPI cards, Orders by Region, Delayed by Region).
