# Data Analyst Portfolio — Sourabh Beniwal

Beginner data analytics projects for practicing SQL, Python and Excel. These are AI-assisted learning projects using public datasets, not professional client work.

## Projects

### 1. Northwind Sales Analysis — SQL
**Dataset:** Microsoft's fictional Northwind sample database.
- 8 SQL queries covering orders, sales, categories, products, shipping countries and customers.
- Used JOIN, GROUP BY, ORDER BY, HAVING, SUM and COUNT.
- Found 830 orders and 89 active customers; Beverages leads sales among categories.

[SQL queries](northwind_analysis.sql) · [Practice database](northwind.sqlite)

### 2. Online Retail Customer Analysis — Python
**Dataset:** UCI Online Retail (real UK retailer invoice lines).
- Checked missing values and filtered purchases and cancellations.
- Summarized sales by month, market and product, and counted repeat purchasers.
- Explored 541,909 invoice lines; 65.58% of identified purchasing customers had multiple purchase invoices in the dataset.

[Executed Jupyter notebook](online_retail_analysis.ipynb)

### 3. Bike Sharing Rental Analysis — Excel
**Dataset:** UCI Bike Sharing (daily Capital Bikeshare data, 2011–2012).
- Used formulas to compare monthly rentals, year-over-year changes and weather groups.
- Calculated a 64.9% increase in total rentals from 2011 to 2012.

[Excel workbook](bike_sharing_analysis.xlsx) · [Report preview](bike_sharing_preview.png)

![Excel rental summary](bike_sharing_preview.png)

## Run the projects

Download and extract [Data-Analyst-Portfolio-v2.zip](Data-Analyst-Portfolio-v2.zip) for the full project folders, instructions, executed results, practice data and references. The retail workbook is downloaded separately using the provided script (about 24 MB).

- SQL queries were tested using SQLite. The official SQL Server sample can also be installed for SSMS practice.
- Excel report uses formulas and a chart, not Power BI or DAX.
- Data sources, licenses and public portfolio inspirations are listed in [SOURCES.md](SOURCES.md).
- [Original v1 archive](Data-Analyst-Portfolio.zip) is retained for reference; the projects above supersede it.
