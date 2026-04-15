# Personal Finance Tracker — ETL & Dashboard

An end-to-end data pipeline that ingests mock South African bank transactions, transforms and categorises them using Python, loads them into a SQLite database, and produces analytical dashboards covering income vs expenses, spending by category, monthly trends, budgeting insights, and anomaly detection.

---

## Project Overview

This project simulates a real-world personal finance ETL pipeline — the kind of data flow used in retail banking analytics teams to monitor customer spending behaviour.

| Layer | Tool | What it does |
|---|---|---|
| Extract | Python / Pandas | Generates and reads mock ZAR transaction data |
| Transform | Pandas + Python logic | Categorises transactions, engineers features |
| Load | SQLite | Stores cleaned data in a structured database |
| Analyse | SQL queries | Aggregates income, expenses, monthly trends |
| Visualise | Matplotlib / Seaborn | Dashboards for spending patterns and anomalies |

---

## Features

- **Transaction categorisation** — rule-based logic maps descriptions to categories (Groceries, Rent, Transport, Utilities, Dining Out, etc.)
- **Income vs Expense summary** — total income and total expenses across the dataset
- **Spending by category** — horizontal bar chart ranking spend per category
- **Monthly trends** — line chart tracking income, expenses, and net savings month-on-month
- **Budgeting insights** — compares actual spend vs a predefined monthly budget per category
- **Anomaly detection** — flags transactions more than 2 standard deviations above average spend

---

## Project Structure

```
personal-finance-tracker/
│
├── notebooks/
│   └── personal_finance_tracker.ipynb   # Main ETL + analysis notebook
│
├── data/
│   └── mock_transactions.csv            # Raw generated transaction data (auto-created)
│
├── outputs/
│   └── categorized_transactions.csv     # Transformed data ready for Tableau
│
├── sql/
│   └── queries.sql                      # All SQL queries used in the project
│
├── dashboard/
│   └── tableau_instructions.md          # Steps to recreate dashboard in Tableau Public
│
├── requirements.txt                     # Python dependencies
└── README.md
```

---

## Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/personal-finance-tracker.git
cd personal-finance-tracker
```

### 2. Install dependencies
```bash
pip install -r requirements.txt
```

### 3. Run the notebook
Open `notebooks/personal_finance_tracker.ipynb` in Jupyter or Google Colab and run all cells top to bottom.

The pipeline will:
1. Generate `mock_transactions.csv` in the data/ folder
2. Transform and categorise all transactions
3. Load everything into a local SQLite database (finance_tracker.db)
4. Run SQL analysis queries
5. Produce all visualisations inline

---

## Dataset

Mock transaction data is generated within the notebook — no external download needed. Transactions are based on realistic South African spending patterns in ZAR, covering January to April 2025 across categories including salary, groceries, rent, utilities, transport, and entertainment.

---

## Key Findings (Sample Data)

- **Total Income:** R33,000 across 4 months
- **Total Expenses:** R14,260 across 4 months
- **Largest expense category:** Rent (R8,500)
- **Anomaly flagged:** Rent payment detected as unusually high relative to average transaction size
- **Monthly net savings** trend visible across Jan–Apr 2025

---

## Skills Demonstrated

- ETL pipeline design (Extract → Transform → Load)
- Python data wrangling with Pandas
- SQL querying and aggregation with SQLite
- Rule-based categorisation logic
- Statistical anomaly detection
- Data visualisation with Matplotlib and Seaborn
- Financial domain knowledge (budgeting, variance analysis)

---

## Tools & Libraries

- Python 3.x
- Pandas
- SQLite3
- Matplotlib
- Seaborn
- Jupyter Notebook / Google Colab

---

## Tableau Public Dashboard

The categorized_transactions.csv output can be imported directly into Tableau Public to recreate all visualisations. See dashboard/tableau_instructions.md for step-by-step instructions.

---

## Author

Built as part of a banking data analytics portfolio targeting entry-level Data Analyst and Data Engineer roles in the South African banking sector.
