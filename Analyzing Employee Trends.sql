CREATE DATABASE  hr_data;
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

SELECT * FROM hrdata;

	SELECT department, COUNT(*) AS employee_count
	FROM hrdata
	GROUP BY department;

	SELECT department, AVG(age) AS average_age
	FROM hrdata
	GROUP BY department;

	SELECT department, job_role, COUNT(*) AS role_count
	FROM hrdata
	GROUP BY department, job_role
	ORDER BY department, role_count DESC;

	SELECT education, AVG(job_satisfaction) AS average_satisfaction
	FROM hrdata
	GROUP BY education;

	SELECT job_satisfaction, AVG(age) AS average_age
	FROM hrdata
	GROUP BY job_satisfaction;

	SELECT age_band, 
		   SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
	FROM hrdata
	GROUP BY age_band;

	SELECT department, AVG(job_satisfaction) AS average_satisfaction
	FROM hrdata
	GROUP BY department
	ORDER BY average_satisfaction DESC, department
	LIMIT 1;

	SELECT education, age_band, 
		   SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
	FROM hrdata
	GROUP BY education, age_band
	ORDER BY attrition_rate DESC
	LIMIT 1;

	SELECT education, AVG(job_satisfaction) AS average_satisfaction
	FROM hrdata
	WHERE business_travel = 'Travel_Frequently'
	GROUP BY education
	ORDER BY average_satisfaction 
	LIMIT 3;

		SELECT age_band, AVG(job_satisfaction) AS average_satisfaction
		FROM hrdata
		WHERE marital_status = 'Married'
		GROUP BY age_band
		ORDER BY average_satisfaction DESC
		LIMIT 1;

