# Tableau Public Dashboard Instructions

## Step 1: Download Tableau Public
Go to https://public.tableau.com and download the free desktop app.

## Step 2: Get the data
Run the notebook fully. It generates categorized_transactions.csv in your outputs/ folder.

## Step 3: Connect to the CSV
1. Open Tableau Public
2. Click "Connect to Data" → "Text File"
3. Select categorized_transactions.csv

## Step 4: Build the charts

**Chart 1 — Income vs Expenses (Bar Chart)**
- Drag Type to Columns, Amount (SUM) to Rows
- Colour by Type

**Chart 2 — Spending by Category (Horizontal Bar)**
- Filter to Type = Expense
- Drag Category to Rows, Amount (SUM) to Columns
- Sort descending

**Chart 3 — Monthly Trends (Line Chart)**
- Drag Date (Month) to Columns, Amount (SUM) to Rows
- Drag Type to Colour, set mark type to Line

## Step 5: Publish
Click File → Save to Tableau Public → sign in → get your shareable URL for your CV.
