# 📊 Employee Attrition Analysis

### An End-to-End HR Data Analytics Project using Python, MySQL & Power BI

## 📌 Project Overview

Employee attrition is one of the major challenges faced by organizations. High employee turnover can affect productivity, increase recruitment costs, and impact overall business performance.

This project analyzes employee attrition patterns using the IBM HR Analytics Employee Attrition & Performance dataset. The objective is to identify key factors associated with employee turnover and present meaningful insights through data analysis and interactive dashboards.

## 🎯 Project Objectives

- Analyze overall employee attrition.
- Identify departments with higher attrition rates.
- Study the relationship between employee tenure and attrition.
- Analyze attrition across salary groups.
- Investigate the impact of overtime on employee attrition.
- Build an interactive HR analytics dashboard.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Data storage and SQL analysis |
| Power BI | Interactive dashboard |
| Git & GitHub | Version control and project hosting |

## 📂 Project Structure

```text
Employee-Attrition-Analysis/
│
├── dataset/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   └── Employee_Attrition_Analysis.ipynb
│
├── mysql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_data_quality_checks.sql
│   ├── 04_analysis_queries.sql
│   └── 05_views.sql
│
├── powerbi/
│   └── Employee_Attrition_Analysis.pbix
│
├── reports/
│
├── documentation/
│
├── analysis_outputs/
│
└── README.md
```

## 📊 Dataset Information

- Dataset: IBM HR Analytics Employee Attrition & Performance
- Total Records: 1,470
- Total Columns: 35
- Employees who stayed: 1,233
- Employees who left: 237

The dataset is fictional and used for analytical and educational purposes.

## 🔍 Project Workflow

### 1. Data Cleaning & EDA – Python

- Loaded and inspected the dataset.
- Checked missing values and duplicate records.
- Performed exploratory data analysis.
- Analyzed employee attrition patterns.
- Created visualizations to understand workforce trends.

### 2. Database Analysis – MySQL

- Created the employee attrition database.
- Imported employee records.
- Performed data quality checks.
- Wrote SQL queries to analyze:
  - Department-wise attrition
  - Tenure-wise attrition
  - Salary-band attrition
  - Overtime-wise attrition
- Created SQL views for reporting.

### 3. Interactive Dashboard – Power BI

Created a two-page interactive HR dashboard featuring:

- Total Employees
- Employees Left
- Employees Stayed
- Overall Attrition Rate
- Department-wise Attrition
- Tenure-wise Attrition
- Salary-band Attrition
- Overtime-wise Attrition Rate
- Department and Gender slicers

## 📈 Key Insights

| Analysis | Finding |
|---|---|
| Overall Attrition | 16.12% |
| Department | Sales has the highest attrition rate at 20.63% |
| Employee Tenure | Employees with 0–1 years of tenure have the highest attrition rate at 34.88% |
| Salary Band | Low salary band has an attrition rate of 54.55% |
| Overtime | Employees working overtime have an attrition rate of 30.53%, compared with 10.44% for those not working overtime |

**Note:** These findings show associations in the dataset and do not establish causation. The low salary band contains only 33 employees.

## 💡 Business Recommendations

1. Strengthen onboarding and employee engagement programs for new employees.
2. Investigate employee retention challenges in the Sales department.
3. Review compensation and career growth opportunities.
4. Evaluate workload and overtime policies.
5. Monitor attrition trends regularly through HR dashboards.

## 📸 Dashboard Preview

### Page 1 – HR Overview
![HR Overview](documentation/HROverview.png)

### Page 2 – Attrition Analysis
![Attrition Analysis](documentation/AttritionAnalysis.png)

## 🚀 How to Run the Project

1. Clone the repository:

```bash
git clone REPOSITORY_URL
```

2. Install Python libraries:

```bash
pip install pandas numpy matplotlib seaborn
```

3. Open the Jupyter Notebook in Google Colab or Jupyter Notebook.

4. Execute the SQL scripts using MySQL Workbench.

5. Open the `.pbix` file using Power BI Desktop.

## 📚 Learning Outcomes

- Practical experience with data cleaning and EDA.
- Understanding of SQL queries, aggregations and views.
- Building interactive dashboards using Power BI.
- Converting raw data into actionable business insights.
- End-to-end data analytics project development.

## 👨‍💻 Author

**Data Analytics Portfolio Project**

Developed as a hands-on project to strengthen practical skills in Python, SQL, and Power BI.

---

⭐ If you find this project useful, consider giving this repository a star!
