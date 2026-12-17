# E-commerce Customer Analytics — Portfolio Pack

## Included
- `ecommerce_customer_analytics_professional.ipynb` — simplified, reusable Python workflow.
- `customer_analytics.sql` — PostgreSQL table and analysis starter queries.
- `customer_analytics_powerbi_excel_guide.xlsx` — field dictionary, dashboard plan, DAX measures and project workflow.

## Important data limitation
The uploaded notebook references a Kaggle file called `customer_master.csv`, but that CSV was not included in the upload. The available notebook code shows customer attributes (ID, name, age, gender, segment, acquisition cost, city, state, country and region). It does not show transaction-level fields such as order ID, product, quantity, order date, revenue or profit. Consequently, this package focuses on customer analytics and does not fabricate sales metrics.

## Run the Python notebook
1. Download `customer_master.csv` from the dataset used by the original notebook.
2. Put it beside the notebook, or update `DATA_PATH` in the first setup cell.
3. Install: `pandas numpy matplotlib seaborn openpyxl jupyter`.
4. Run all cells. Outputs are written to an `outputs/` folder, including an Excel workbook and CSVs.

## Suggested Power BI page
KPI cards (customer count, average age, average CAC, median CAC); donut charts (gender, segment, region); bar charts (top states, CAC by segment/region); matrix (region × segment); scatter plot (age vs CAC); slicers (region, state, gender, segment).

## To turn this into a full e-commerce sales project
Obtain and relate transaction tables: Orders, OrderItems, Products, Payments and Customers. Then add revenue, orders, AOV, profit, return rate, repeat purchase rate and monthly trends. Do not label acquisition cost as sales revenue.
