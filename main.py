import pandas as pd
import mysql.connector

# Load CSV file
csv_path = r"Analyzing Employee Trends.csv"
df = pd.read_csv(csv_path)

# MySQL connection
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="sayam2005@",  # Remove extra space
    database="hr_data"
)
cursor = conn.cursor()

# Insert data into 'hrdata' table
for _, row in df.iterrows():
    cursor.execute("""
        INSERT INTO hrdata (
            emp_no, gender, marital_status, age_band, age,
            department, education, education_field, job_role,
            business_travel, employee_count, attrition,
            attrition_label, job_satisfaction, active_employee
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, tuple(row))

conn.commit()
cursor.close()
conn.close()
