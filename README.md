# 📊 Retail Sales & Margin Optimization Analysis

<div align="center">
  
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![Jupyter Notebook](https://img.shields.io/badge/Jupyter-F37626.svg?&style=for-the-badge&logo=Jupyter&logoColor=white)

  <p>An end-to-end Data Analytics project showcasing skills in <b>SQL</b>, <b>Python</b>, and <b>Power BI</b>.</p>
  <p>
    👤 <b>Author:</b> Jayesh Muley &nbsp;|&nbsp; 
    🔗 <b>GitHub:</b> <a href="https://github.com/jayesh3103">@jayesh3103</a>
  </p>
</div>

---

## 📖 Project Overview

This project analyzes a fictional retail company's sales data to extract meaningful business insights regarding revenue, profit margins, regional performance, and the impact of discounts. The workflow covers data processing, database querying, and interactive visualization to deliver actionable strategic recommendations.

## 🛠️ Tech Stack & Tools

- **Data Processing & EDA:** Python (Pandas, NumPy)
- **Data Visualization:** Python (Matplotlib, Seaborn), Power BI
- **Database Management & Querying:** SQL (MySQL/PostgreSQL compatible)
- **Version Control:** Git & GitHub

## 📂 Project Structure

```text
.
├── data/
│   ├── sales_data.csv                 # Raw dataset (ensure this is placed here)
│   ├── sales_data_cleaned.csv         # Cleaned dataset (generated via Python)
│   └── summary_statistics.csv         # Aggregate stats (generated via Python)
├── SQL Query/
│   ├── create_tables.sql              # DDL schema definition
│   └── data_analysis.sql              # Complex analytical SQL queries
├── Python/
│   ├── data_cleaning_eda.py           # Python script for ETL & EDA
│   └── visualizations/                # Auto-generated plots from Python
├── customer_behavior_dashboard.pbix   # Interactive Power BI Dashboard
├── project_report.md                  # Detailed final analysis report
└── README.md                          # This file
```

## 💡 Key Business Insights Discovered

1. **Discounting Strategy Flaw**: Higher discounts (above 20%) severely cannibalize profits without a proportionate increase in sales volume.
2. **Category Stars**: The 'Technology' category drives the highest profit margins despite having lower order volume than 'Office Supplies'.
3. **Regional Weakness**: Specific sub-regions consistently underperform, identifying clear expansion or consolidation targets.

_(Check the [`project_report.md`](project_report.md) for the full detailed analysis)._

## 🚀 How to Run This Project Locally

1. **Clone this repository:**
   ```bash
   git clone https://github.com/jayesh3103/Retail-Sales-Analytics-Pipeline.git
   ```
2. **Install Python dependencies:**
   ```bash
   pip install pandas numpy matplotlib seaborn
   ```
3. **Run the Python analysis:**
   ```bash
   cd Python
   python data_cleaning_eda.py
   ```
   _(Note: Ensure your `sales_data.csv` is placed in the `data/` directory before running the script)_
4. **Run SQL Analysis:** Execute the SQL scripts located in the `SQL Query/` directory in your preferred SQL client against the generated clean CSV data.
5. **View Dashboard:** Open the `customer_behavior_dashboard.pbix` file to view the final interactive dashboard.

---

<div align="center">
  <i>Developed with ❤️ by Jayesh Muley</i>
</div>
