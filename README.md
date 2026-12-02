# Employee Trends Analysis Project

![Project Status](https://img.shields.io/badge/Status-Completed-success)
![Python](https://img.shields.io/badge/Python-3.8+-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.0+-orange)
![License](https://img.shields.io/badge/License-MIT-green)

## 📋 Project Overview

A comprehensive HR analytics project that analyzes employee trends across demographics, job satisfaction, and attrition patterns using SQL-based data analysis. This project demonstrates data engineering, SQL analytics, and business intelligence capabilities through systematic analysis of 1,470 employee records.

## 🎯 Objectives

- Understand workforce distribution across departments and job roles
- Identify attrition risk factors based on demographics and organizational variables
- Analyze job satisfaction patterns across different employee segments
- Provide data-driven recommendations for improving employee retention and satisfaction

## 📊 Key Findings

- **R&D Department Dominance**: Research & Development represents the largest workforce segment
- **Age-Based Attrition**: Younger employees (Under 25 and 25-34) show significantly higher turnover rates
- **Education Impact**: Education level correlates inversely with attrition in certain demographics
- **Travel Correlation**: Employees who travel frequently show distinct satisfaction patterns
- **Marital Status Insights**: Married employees in specific age bands demonstrate highest job satisfaction

## 🗂️ Project Structure

```
Employee-Trends-Analysis/
│
├── data/
│   └── Analyzing_Employee_Trends.csv          # Source dataset (1,470 records)
│
├── scripts/
│   ├── main.py                                 # Python ETL pipeline
│   └── Analyzing_Employee_Trends.sql          # SQL analytical queries
│
├── reports/
│   └── Employee_Trends_Analysis_Report.docx   # Comprehensive analysis report
│
└── README.md                                   # Project documentation
```

## 📁 Dataset Description

**File**: `Analyzing_Employee_Trends.csv`

**Records**: 1,470 employees

**Attributes** (15 fields):
- `emp_no` - Employee Number (Primary Key)
- `gender` - Employee Gender
- `marital_status` - Marital Status (Single, Married, Divorced)
- `age_band` - Age Range Category (Under 25, 25-34, 35-44, 45-54, Over 55)
- `age` - Exact Age
- `department` - Department Name (R&D, Sales, HR)
- `education` - Education Level (High School, Associate's, Bachelor's, Master's)
- `education_field` - Field of Study
- `job_role` - Job Title/Position
- `business_travel` - Travel Frequency (Non-Travel, Travel_Rarely, Travel_Frequently)
- `employee_count` - Count indicator
- `attrition` - Attrition Status (Yes/No)
- `attrition_label` - Attrition Category
- `job_satisfaction` - Satisfaction Score (1-4 scale)
- `active_employee` - Active Status (0/1)

## 🛠️ Technology Stack

| Component | Technology | Purpose |
|-----------|-----------|---------|
| **Database** | MySQL 8.0+ | Relational database for structured data storage |
| **Data Processing** | Python 3.8+ | ETL pipeline and data manipulation |
| **Libraries** | pandas, mysql-connector-python | Data handling and database connectivity |
| **Query Language** | SQL | Complex analytical queries |
| **Data Format** | CSV | Source data format |

## 🚀 Installation & Setup

### Prerequisites

- Python 3.8 or higher
- MySQL 8.0 or higher
- pip (Python package manager)

### Step 1: Clone the Repository

```bash
git clone https://github.com/thesayambatra/employee-trends-analysis.git
cd employee-trends-analysis
```

### Step 2: Install Python Dependencies

```bash
pip install pandas mysql-connector-python
```

### Step 3: Setup MySQL Database

```bash
# Login to MySQL
mysql -u root -p

# Create database
CREATE DATABASE hr_data;
```

### Step 4: Configure Database Connection

Edit `main.py` and update the database credentials:

```python
conn = mysql.connector.connect(
    host="localhost",
    user="your_username",      # Update with your MySQL username
    password="your_password",  # Update with your MySQL password
    database="hr_data"
)
```

## 📝 Usage Guide

### Step 1: Create Database Schema

Run the SQL schema creation script:

```bash
mysql -u root -p hr_data < scripts/Analyzing_Employee_Trends.sql
```

Or execute in MySQL:

```sql
USE hr_data;

CREATE TABLE hrdata (
    emp_no INT,
    gender VARCHAR(10),
    marital_status VARCHAR(20),
    age_band VARCHAR(20),
    age INT,
    department VARCHAR(50),
    education VARCHAR(50),
    education_field VARCHAR(50),
    job_role VARCHAR(50),
    business_travel VARCHAR(50),
    employee_count INT,
    attrition VARCHAR(10),
    attrition_label VARCHAR(20),
    job_satisfaction INT,
    active_employee INT
);
```

### Step 2: Load Data into Database

Execute the Python ETL script:

```bash
python scripts/main.py
```

This will:
- Read the CSV file
- Connect to MySQL database
- Insert all 1,470 records into the `hrdata` table
- Commit the transaction

### Step 3: Run Analytical Queries

Execute the SQL queries from `Analyzing_Employee_Trends.sql` to generate insights:

```bash
mysql -u root -p hr_data < scripts/Analyzing_Employee_Trends.sql
```

Or run queries individually in MySQL Workbench or command line.

## 🔍 Analytical Queries

### 1. Employee Count by Department
```sql
SELECT department, COUNT(*) AS employee_count
FROM hrdata
GROUP BY department;
```

### 2. Average Age by Department
```sql
SELECT department, AVG(age) AS average_age
FROM hrdata
GROUP BY department;
```

### 3. Job Role Distribution
```sql
SELECT department, job_role, COUNT(*) AS role_count
FROM hrdata
GROUP BY department, job_role
ORDER BY department, role_count DESC;
```

### 4. Satisfaction by Education Level
```sql
SELECT education, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
GROUP BY education;
```

### 5. Attrition Rate by Age Band
```sql
SELECT age_band, 
       SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hrdata
GROUP BY age_band;
```

### 6. Department with Highest Satisfaction
```sql
SELECT department, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
GROUP BY department
ORDER BY average_satisfaction DESC, department
LIMIT 1;
```

### 7. Highest Attrition: Education & Age Combination
```sql
SELECT education, age_band, 
       SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hrdata
GROUP BY education, age_band
ORDER BY attrition_rate DESC
LIMIT 1;
```

### 8. Travel Impact on Satisfaction
```sql
SELECT education, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
WHERE business_travel = 'Travel_Frequently'
GROUP BY education
ORDER BY average_satisfaction 
LIMIT 3;
```

### 9. Married Employees Satisfaction by Age
```sql
SELECT age_band, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
WHERE marital_status = 'Married'
GROUP BY age_band
ORDER BY average_satisfaction DESC
LIMIT 1;
```

## 📈 Key Insights

### Departmental Analysis
- **Workforce Distribution**: Identifies department sizes and resource allocation
- **Age Demographics**: Reveals experience levels across departments
- **Role Composition**: Shows job title distribution within departments

### Job Satisfaction Patterns
- **Education Correlation**: Higher education levels show varying satisfaction patterns
- **Age Impact**: Different generations demonstrate distinct workplace expectations
- **Department Benchmarks**: Identifies best-performing departments

### Attrition Risk Factors
- **High-Risk Segments**: Younger employees (Under 25, 25-34) require targeted retention
- **Education-Age Intersection**: Specific combinations show elevated turnover risk
- **Predictive Indicators**: Enables proactive intervention strategies

### Travel & Work-Life Balance
- **Frequent Travelers**: Show lower satisfaction in certain education segments
- **Support Requirements**: Identifies need for travel compensation programs
- **Policy Benchmarks**: Married employees provide work-life balance insights

## 💡 Strategic Recommendations

### 1. Retention Initiatives
- Develop mentorship programs for early-career professionals
- Create clear career progression pathways
- Address specific high-attrition demographic segments

### 2. Work-Life Balance Enhancement
- Implement support for frequent travelers
- Consider flexible work arrangements
- Provide additional benefits for high-travel roles

### 3. Role-Education Alignment
- Ensure job requirements match educational qualifications
- Address overqualification or underutilization issues
- Develop continuing education programs

### 4. Department-Specific Interventions
- Share best practices from high-satisfaction departments
- Investigate satisfaction differences systematically
- Allocate resources based on departmental needs

### 5. Continuous Monitoring
- Establish quarterly analytics reviews
- Implement predictive attrition models
- Create real-time HR dashboards

## 📊 Sample Output

```
Department Analysis:
+----------------+----------------+
| department     | employee_count |
+----------------+----------------+
| R&D            | 961            |
| Sales          | 446            |
| HR             | 63             |
+----------------+----------------+

Attrition by Age Band:
+------------+----------------+
| age_band   | attrition_rate |
+------------+----------------+
| Under 25   | 38.10%         |
| 25 - 34    | 21.45%         |
| 35 - 44    | 14.28%         |
| 45 - 54    | 10.91%         |
| Over 55    | 8.62%          |
+------------+----------------+
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Future Enhancements

- [ ] Implement predictive ML models for attrition forecasting
- [ ] Create interactive Power BI/Tableau dashboards
- [ ] Add time-series analysis for trend forecasting
- [ ] Integrate performance review data
- [ ] Develop automated alerting for high-risk segments
- [ ] Build REST API for real-time analytics

## 📧 Contact

**Sayam Batra**

- Portfolio: [sayambatra.in/portfolio](https://sayambatra.in/portfolio)
- GitHub: [@thesayambatra](https://github.com/thesayambatra)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Dataset inspiration from HR analytics case studies
- SQL optimization techniques from database best practices
- Python ETL patterns from data engineering community

## 📚 References

- [pandas Documentation](https://pandas.pydata.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [HR Analytics Best Practices](https://www.shrm.org/)

---

**⭐ If you find this project helpful, please consider giving it a star!**

*Last Updated: December 2024*
