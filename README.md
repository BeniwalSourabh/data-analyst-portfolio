# Data Analyst Portfolio

Three beginner-friendly SQL and Python practice projects.

| Project | Tools |
| --- | --- |
| E-commerce Inventory Analysis | Microsoft SQL Server |
| Hotel Booking Cancellation Analysis | Python, Pandas, Seaborn |
| E-commerce Delivery Performance Analysis | SQL, Python, Matplotlib |

## 1. E-commerce Inventory Analysis

The aim is to check product prices, stock levels and historical discounts.

- [Setup SQL](inventory_setup.sql) — 77 products, 8 categories, 2,155 order lines.
- [Analysis SQL](inventory_analysis.sql) — six queries using joins, grouping, filtering and aggregates.
- [Results](inventory_results.md)

**Findings:** 69 active products, Seafood has 701 units in stock, and Gorgonzola Telino has no stock but 70 units on order.

Data: Microsoft's fictional [Northwind sample database](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs), [MIT license](LICENSE-Microsoft.txt). A subset of three tables is included. To try it, create and select an empty InventoryDB in SSMS, run inventory_setup.sql once, then run inventory_analysis.sql. Query logic and results were checked in SQLite; still run the scripts in SQL Server.

## 2. Hotel Booking Cancellation Analysis

[Open notebook](hotel_booking_analysis.ipynb)

Clean booking data and compare cancellation rates by hotel type, distribution channel and lead time; plot arrival reservations by month in 2016.

**Findings:** 119,210 usable bookings, 37.08% canceled. City hotel cancellation rate was 41.79% versus 27.77% for resort hotel. Bookings with 91+ days of lead time had a 50.66% cancellation rate.

Data: Antonio, N., de Almeida, A. and Nunes, L. (2019), *Hotel booking demand datasets*, [Data in Brief](https://doi.org/10.1016/j.dib.2018.11.126), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The notebook loads the combined CSV from [TidyTuesday](https://github.com/rfordatascience/tidytuesday/tree/main/data/2020/2020-02-11). It selects necessary columns, fills four missing children values with zero and excludes invalid/no-guest bookings. No automatic deduplication because bookings lack a unique ID. Download the CSV as hotels.csv next to the notebook if you prefer to run offline.

## 3. E-commerce Delivery Performance Analysis

[Open notebook](delivery_analysis.ipynb) | [SQL query](delivery_queries.sql)

Join delivered orders, customer states and reviews; calculate delivery time, late-delivery rates and compare ratings. Multiple reviews are averaged per order before joining.

**Findings:** 96,470 valid delivered orders, average delivery time 12.56 days, 6.77% late deliveries. Average review score was 4.29/5 for on-time orders versus 2.27/5 for late deliveries.

Data: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/), for non-commercial learning. The dataset-derived outputs in this project are under the same license. The raw files are not committed. Download and extract these three CSV files into a folder called data alongside the delivery notebook:

- olist_orders_dataset.csv
- olist_customers_dataset.csv
- olist_order_reviews_dataset.csv

Late means delivered after the estimated calendar date. Undelivered orders are excluded. Review score comparisons are associations, not proof of causation.

## Run the Python notebooks

```bash
pip install -r requirements.txt
jupyter notebook
```

Open either notebook and run all cells. Both notebooks have saved outputs and charts for viewing directly on GitHub.
