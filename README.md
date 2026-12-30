# Data Analyst Portfolio

Three reproducible, AI-assisted analytics case studies using explicitly synthetic data. Intended as learning and portfolio practice, not actual client results.

**[Download the complete source projects and datasets](Data-Analyst-Portfolio.zip)**. Extract the ZIP to access separate project directories, Python scripts, SQL Server and SQLite queries, CSV source/clean/summary datasets, an Excel workbook, Power BI report instructions and tests.

## 1. E-commerce sales and revenue analysis

SQL, Python, Excel-compatible datasets and a Power BI report-build guide.

- Processed 5,015 synthetic rows into 4,998 valid unique orders; 4,618 were completed.
- INR 11,011,259.50 net revenue; INR 4,289,259.50 gross profit (38.95% margin).
- Grouped sales by month, product category and region, ranked products and calculated return rate.

![Sales chart](sales_overview.png)

## 2. Customer churn analysis

Python, Pandas, NumPy, Matplotlib and Seaborn.

- Cleaned 2,012 synthetic customer records into 1,999 unique valid customers.
- Overall churn 20.01%; monthly contract customers had 27.08% churn.
- Compared churn by contract, tenure and support tickets. Associations are not causal evidence.

![Churn chart](churn_overview.png)

## 3. HR employee attrition analysis

Excel, SQL and Python.

- Analysed a synthetic cohort of 600 employees, with 67 simulated departures (11.17%).
- Compared departure rates by department and overtime group.
- Inspect the editable [Excel report](employee_attrition.xlsx).

![HR chart](attrition_overview.png)

## Run locally

Extract the ZIP, open the folder data-analyst-portfolio in VS Code and use Python 3.11+.

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python run_all.py
python -m unittest discover -s tests -v
```

The three reconciliation tests passed for the supplied seeded dataset. SQL Server and native Power BI Desktop exercises need local software; the SQL Server scripts are supplied, but no native .pbix file is included. All source datasets and outputs are reproducible using the generator. Review and run the projects independently before discussing them in interviews.
