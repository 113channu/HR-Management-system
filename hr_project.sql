Create database HR_databasemanagement;


   DROP existing objects (safe order)
  
IF OBJECT_ID('dbo.dependents', 'U') IS NOT NULL DROP TABLE dbo.dependents;
IF OBJECT_ID('dbo.employees', 'U') IS NOT NULL DROP TABLE dbo.employees;
IF OBJECT_ID('dbo.departments', 'U') IS NOT NULL DROP TABLE dbo.departments;
IF OBJECT_ID('dbo.jobs', 'U') IS NOT NULL DROP TABLE dbo.jobs;
IF OBJECT_ID('dbo.locations', 'U') IS NOT NULL DROP TABLE dbo.locations;
IF OBJECT_ID('dbo.countries', 'U') IS NOT NULL DROP TABLE dbo.countries;
IF OBJECT_ID('dbo.regions', 'U') IS NOT NULL DROP TABLE dbo.regions;

PRINT 'Dropped existing HR tables if they existed';




CREATE TABLE regions (
  region_id INT PRIMARY KEY,
  region_name VARCHAR(50) NOT NULL
);

CREATE TABLE countries (
  country_id CHAR(2) PRIMARY KEY,
  country_name VARCHAR(50) NOT NULL,
  region_id INT NOT NULL,
  CONSTRAINT fk_countries_regions FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE locations (
  location_id INT PRIMARY KEY,
  street_address VARCHAR(100),
  postal_code VARCHAR(20),
  city VARCHAR(50) NOT NULL,
  state_province VARCHAR(50),
  country_id CHAR(2) NOT NULL,
  CONSTRAINT fk_locations_countries FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

CREATE TABLE jobs (
  job_id VARCHAR(10) PRIMARY KEY,
  job_title VARCHAR(50) NOT NULL,
  min_salary DECIMAL(10,2),
  max_salary DECIMAL(10,2)
);

CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(50) NOT NULL,
  manager_id INT NULL,
  location_id INT NULL,
  CONSTRAINT fk_depts_locations FOREIGN KEY (location_id) REFERENCES locations(location_id)
);


CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100),
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  job_id VARCHAR(10) NOT NULL,
  salary DECIMAL(10,2),
  manager_id INT NULL,
  department_id INT NULL,
  CONSTRAINT fk_employees_jobs FOREIGN KEY (job_id) REFERENCES jobs(job_id),
  CONSTRAINT fk_employees_departments FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


ALTER TABLE departments
ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE employees
ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE dependents (
  dependent_id INT IDENTITY(1,1) PRIMARY KEY,
  employee_id INT NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  relationship VARCHAR(30),
  CONSTRAINT fk_dependents_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

PRINT 'Created tables: regions, countries, locations, jobs, departments, employees, dependents';


  

-- Regions
INSERT INTO regions (region_id, region_name) VALUES
(1, 'Europe'),
(2, 'Americas'),
(3, 'Asia'),
(4, 'Middle East and Africa');

-- Countries
INSERT INTO countries (country_id, country_name, region_id) VALUES
('US', 'United States', 2),
('UK', 'United Kingdom', 1),
('CN', 'China', 3),
('IN', 'India', 3),
('DE', 'Germany', 1);

-- Locations
INSERT INTO locations (location_id, street_address, postal_code, city, state_province, country_id) VALUES
(1000, '200 Market St', '94105', 'San Francisco', 'CA', 'US'),
(1100, '10 Downing St', 'SW1A', 'London', NULL, 'UK'),
(1200, '1 Nanjing Rd', '200000', 'Shanghai', NULL, 'CN'),
(1300, 'MG Road', '560001', 'Bengaluru', 'Karnataka', 'IN'),
(1400, 'Unter den Linden 1', '10117', 'Berlin', NULL, 'DE');

-- Jobs
INSERT INTO jobs (job_id, job_title, min_salary, max_salary) VALUES
('AD_PRES','President',20000,40000),
('AD_VP','Administration Vice President',15000,30000),
('IT_PROG','Programmer',4000,12000),
('SA_REP','Sales Representative',3000,12000),
('HR_REP','HR Representative',2500,8000);

-- Departments
INSERT INTO departments (department_id, department_name, manager_id, location_id) VALUES
(10, 'Administration', NULL, 1000),
(20, 'Marketing', NULL, 1100),
(30, 'Purchasing', NULL, 1200),
(40, 'Human Resources', NULL, 1300),
(50, 'Shipping', NULL, 1400);

-- Employees (a representative subset)
INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, manager_id, department_id) VALUES
(100, 'Steven', 'King', 'SKING@example.com', '515.123.4567', '2003-06-17', 'AD_PRES', 24000, NULL, 10),
(101, 'Neena', 'Kochhar', 'NKOCHHAR@example.com', '515.123.4568', '2005-09-21', 'AD_VP', 17000, 100, 10),
(102, 'Lex', 'De Haan', 'LDEHAAN@example.com', '515.123.4569', '2001-01-13', 'AD_VP', 17000, 100, 10),
(103, 'Alexander', 'Hunold', 'AHUNOLD@example.com', '590.423.4567', '2006-01-03', 'IT_PROG', 9000, 102, 30),
(104, 'Bruce', 'Ernst', 'BERNST@example.com', '590.423.4568', '2007-05-21', 'IT_PROG', 6000, 103, 30),
(105, 'David', 'Austin', 'DAUSTIN@example.com', NULL, '2005-06-25', 'IT_PROG', 4800, 103, 30),
(106, 'Valli', 'Pataballa', 'VPATABALLA@example.com', '590.423.4569', '2006-02-05', 'SA_REP', 4800, 101, 20),
(107, 'Diana', 'Lorentz', 'DLORENTZ@example.com', '590.423.4570', '2007-02-07', 'SA_REP', 4200, 101, 20);


UPDATE departments SET manager_id = 100 WHERE department_id = 10;
UPDATE departments SET manager_id = 101 WHERE department_id = 20;
UPDATE departments SET manager_id = 103 WHERE department_id = 30;

-- Dependents
INSERT INTO dependents (employee_id, first_name, last_name, relationship) VALUES
(101, 'Asha', 'Kochhar', 'Child'),
(103, 'Maya', 'Hunold', 'Spouse'),
(105, 'Ravi', 'Austin', 'Child'),
(106, 'Kiran', 'Pataballa', 'Spouse');

PRINT 'Inserted sample data into regions, countries, locations, jobs, departments, employees, dependents';


  
-- Create an index on employees.department_id for faster group by / joins
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);

   
  

-- Task 1: Basic SELECT / ORDER / DISTINCT / TOP / WHERE
SELECT * FROM employees;

SELECT employee_id, first_name, last_name, hire_date FROM employees;

SELECT first_name, last_name, salary, salary * 2 AS new_salary FROM employees;

SELECT employee_id, first_name, last_name, hire_date, salary
FROM employees
ORDER BY employee_id;

SELECT * FROM employees ORDER BY first_name ASC, last_name DESC;

SELECT DISTINCT salary FROM employees ORDER BY salary DESC;

SELECT TOP 5 employee_id, first_name, last_name, salary FROM employees ORDER BY salary DESC;

SELECT * FROM employees WHERE salary > 10000 ORDER BY salary DESC;

SELECT * FROM employees WHERE last_name = 'King';

SELECT * FROM employees WHERE phone_number IS NULL;

-- Task 2: Logical operators, LIKE, BETWEEN, IN, EXISTS
SELECT * FROM employees WHERE salary > 5000 AND salary < 7000;

SELECT * FROM employees WHERE salary IN (4800, 4200);

SELECT * FROM employees WHERE first_name LIKE 'D%';

SELECT * FROM employees WHERE salary BETWEEN 4000 AND 10000;

SELECT e.* FROM employees e WHERE EXISTS (SELECT 1 FROM dependents d WHERE d.employee_id = e.employee_id);

-- Task 3: JOINs
-- employees + jobs + departments sample
SELECT e.first_name, e.last_name, j.job_title, d.department_name
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, e.last_name;

-- Left join: countries + locations
SELECT c.country_id, c.country_name, l.city, l.street_address
FROM countries c
LEFT JOIN locations l ON c.country_id = l.country_id
ORDER BY c.country_name;

-- Self join: manager - direct reports
SELECT e.employee_id, e.first_name + ' ' + e.last_name AS employee_name,
       m.employee_id AS manager_id, m.first_name + ' ' + m.last_name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id
ORDER BY manager_name;

-- Cross join example (generate combinations)
SELECT c.country_name, j.job_title
FROM countries c
CROSS JOIN jobs j
ORDER BY c.country_name, j.job_title;

-- Task 4: GROUP BY / HAVING
SELECT department_id, COUNT(*) AS headcount
FROM employees
GROUP BY department_id
ORDER BY headcount DESC;

SELECT department_id, MIN(salary) AS min_sal, MAX(salary) AS max_sal, AVG(salary) AS avg_sal
FROM employees
GROUP BY department_id;

SELECT manager_id, COUNT(*) AS direct_reports
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING COUNT(*) >= 1;

-- Task 5: Set operators, EXISTS, CASE, UPDATE
-- UNION example combining employees and dependents names
SELECT employee_id AS id, first_name + ' ' + last_name AS full_name, 'EMPLOYEE' AS role
FROM employees
UNION
SELECT dependent_id AS id, first_name + ' ' + last_name AS full_name, 'DEPENDENT' AS role
FROM dependents
ORDER BY full_name;

-- CASE example: salary band
SELECT first_name, last_name, salary,
  CASE
    WHEN salary < 3000 THEN 'Low'
    WHEN salary BETWEEN 3000 AND 7000 THEN 'Average'
    WHEN salary > 7000 THEN 'High'
    ELSE 'Unknown'
  END AS salary_band
FROM employees
ORDER BY salary DESC;

-- UPDATE example: change a last name (example)
UPDATE employees SET last_name = 'Lopez' WHERE employee_id = 105 AND last_name = 'Austin';

-- Revert update (for idempotency in repeated runs, comment out if not needed)
UPDATE employees SET last_name = 'Austin' WHERE employee_id = 105 AND last_name = 'Lopez';

-- Advanced subqueries
SELECT * FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);

SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;

-- employees whose salary greater than the min salary of all departments (example using ALL)
SELECT * FROM employees e
WHERE e.salary > ALL (SELECT MIN(salary) FROM employees GROUP BY department_id);

-- L: salary difference from department avg
SELECT e.employee_id, e.first_name, e.last_name, e.salary, d.avg_salary,
       e.salary - d.avg_salary AS diff_from_dept_avg
FROM employees e
JOIN (
  SELECT department_id, AVG(salary) AS avg_salary
  FROM employees
  GROUP BY department_id
) d ON e.department_id = d.department_id
ORDER BY e.employee_id;


-- View: employee full profile
IF OBJECT_ID('vw_employee_profile','V') IS NOT NULL DROP VIEW vw_employee_profile;
GO
CREATE VIEW vw_employee_profile as
SELECT e.employee_id, e.first_name, e.last_name, e.email, e.phone_number, e.hire_date,
       j.job_title, e.salary, d.department_name, l.city, c.country_name, m.first_name AS manager_first, m.last_name AS manager_last
FROM employees e
LEFT JOIN jobs j ON e.job_id = j.job_id
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN locations l ON d.location_id = l.location_id
LEFT JOIN countries c ON l.country_id = c.country_id
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- Query the view
SELECT TOP 100 * FROM vw_employee_profile ORDER BY employee_id;


