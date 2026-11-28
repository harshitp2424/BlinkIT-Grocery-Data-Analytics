# BlinkIT Grocery Sales and Outlet Performance Analysis

## Project Overview
This project focuses on analyzing BlinkIT grocery sales data to understand product performance, outlet performance, sales trends, and customer ratings.

The project uses SQL, Python, Excel, and Power BI to perform end-to-end data analysis and create interactive dashboards for business insights.

## Project Objectives
- Analyze overall grocery sales performance.
- Identify top-performing product categories.
- Evaluate outlet performance.
- Understand the impact of outlet size and location on sales.
- Analyze product visibility and customer ratings.
- Generate actionable business insights.

## Tools & Technologies
- **SQL:** MySQL
- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Microsoft Excel:** Data Analysis and Dashboard
- **Power BI:** Interactive Dashboards
- **Jupyter Notebook:** Exploratory Data Analysis
- **VS Code:** Project Development

## Project Structure

```text
BlinkIT-Project/
│
├── data/
├── excel/
├── notebook/
├── powerbi/
├── reports/
├── sql/
├── README.md
└── requirements.txt
```

## Project Workflow

1. Data inspection and understanding
2. Data cleaning and preprocessing
3. SQL-based business analysis
4. Python Exploratory Data Analysis (EDA)
5. Excel Dashboard Development
6. Power BI Dashboard Development
7. Business insights and recommendations

## Power BI Dashboards

The Power BI report contains three interactive pages:

1. Executive Summary
2. Product & Outlet Analysis
3. Outlet Performance

## Key Metrics
- Total Sales
- Average Rating
- Total Outlets
- Total Items
- Total Categories
- Average Sales per Outlet

## Project Status

- Excel Dashboard: Completed
- SQL Analysis: Completed
- Python EDA: Completed
- Power BI Dashboards: Completed
- Project Documentation: In Progress

## Author
Harshit Parmar

## Dashboard Screenshots

### 1. Executive Summary
![Executive Summary](powerbi/Executive_Summary.png)

### 2. Product & Outlet Analysis
![Product & Outlet Analysis](powerbi/Product_Outlet_Analysis.png)

### 3. Outlet Performance
![Outlet Performance](powerbi/Outlet_Performance.png)


## Project Workflow

The project follows an end-to-end data analytics workflow:

1. **Data Collection:** Load the raw BlinkIT grocery sales dataset.
2. **Data Inspection:** Examine dataset structure, columns, data types, and missing values.
3. **Data Cleaning:** Handle missing values, duplicates, and inconsistencies using Python.
4. **Exploratory Data Analysis (EDA):** Analyze sales, product categories, outlet characteristics, and customer ratings.
5. **SQL Analysis:** Perform business queries using MySQL to extract meaningful insights.
6. **Excel Analysis:** Organize data and analyze key performance indicators.
7. **Power BI Visualization:** Build interactive dashboards to present business performance.
8. **Business Insights:** Identify trends and opportunities for better business decisions.


## Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/harshitp2424/BlinkIT-Grocery-Data-Analytics.git
cd BlinkIT-Grocery-Data-Analytics
```

### 2. Set Up Python Environment

```bash
python -m venv .venv
```

Activate the environment on Windows:

```bash
.venv\Scripts\activate
```

### 3. Install Required Libraries

```bash
pip install -r requirements.txt
```

### 4. Run Python Notebooks

```bash
jupyter notebook
```

Open the notebooks inside the `notebook` folder and run them in sequence.

### 5. Run SQL Analysis

- Open MySQL Workbench.
- Execute the SQL scripts inside the `sql` folder in sequence.
- Explore the business analysis queries.

### 6. Open Power BI Dashboard

Open `powerbi/BlinkIt_Dashboard.pbix` using Power BI Desktop.


## Key Performance Indicators (KPIs)

The Executive Summary dashboard highlights the following key metrics:
### Executive Summary dashboard - KPIs

| KPI | Value |
|---|---:|
| Total Sales | 1.20M |
| Average Rating | 3.92 |
| Total Outlets | 10 |
| Total Items | 1,553 |

### Product & Outlet Analysis – KPIs

| KPI | Value |
|---|---:|
| Average Rating | 3.92 |
| Average Visibility | 0.07 |
| Average Weight | 12.88 |
| Total Categories | 16 |

### Outlet Performance – KPIs

| KPI | Value |
|---|---:|
| Average Sales per Outlet | 20.17K |
| Average Rating | 3.9 |
| Total Outlets | 10 |
| Total Categories | 16 |


## Key Business Insights

Based on the analysis of BlinkIT grocery sales data, the following insights were identified:

1. **Top-Selling Item Type:** Fruits & Vegetables generate the highest sales among all item types.
2. **Fat Content Analysis:** Low Fat products generate higher sales compared to Regular products.
3. **Item Size Analysis:** Medium-sized items contribute the highest sales.
4. **Outlet Location Analysis:** Tier 3 outlets generate the highest sales among location tiers.
5. **Outlet Type Analysis:** Supermarket Type 1 records the highest sales among outlet types.
6. **Outlet Establishment Analysis:** Outlets established in 2018 show the highest sales among establishment-year categories.


## Project Structure

```text
BlinkIT_Grocery_Analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── excel/
│   ├── BlinkIT_Analysis.xlsx
│   └── create_excel.py
│
├── notebook/
│   ├── 01_Data_Inspection.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   └── 03_EDA_Analysis.ipynb
│
├── powerbi/
│   ├── BlinkIt_Dashboard.pbix
│   ├── Executive_Summary.png
│   ├── Product_Outlet_Analysis.png
│   └── Outlet_Performance.png
│
├── reports/
├── sql/
├── README.md
└── requirements.txt

```



## Future Scope

The project can be further enhanced through the following improvements:

- **Advanced Sales Forecasting:** Use Machine Learning to predict future grocery sales.
- **Customer Segmentation:** Identify customer purchasing patterns and preferences.
- **Inventory Optimization:** Analyze product demand to improve stock management.
- **Automated Reporting:** Develop automated reports for regular business monitoring.
- **Advanced Dashboards:** Add more interactive visualizations and performance tracking.

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, SQL, Excel, and Power BI. It transforms raw grocery sales data into meaningful business insights that can support better decision-making and improve outlet performance.