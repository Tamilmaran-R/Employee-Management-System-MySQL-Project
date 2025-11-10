
CREATE DATABASE employee_management;
USE employee_management;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
)

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender CHAR(1),
    hire_date DATE,
    dept_id INT,
    job_title VARCHAR(100),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
)

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT,
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    pay_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
)

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    dept_id INT,
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
)


Top 5 highest-paid employees

select e.first_name,e.last_name,s.salary
from employees as e
join salaries as s on e.emp_id=s.emp_id
order by s.salary desc 
limit 5
---------------------------------------
Average salary by department
select d.dept_name,round(avg(s.salary),2) as average_salary
from employees as e
join departments as d on e.dept_id=d.dept_id
join salaries as s on e.emp_id=s.emp_id
group by d.dept_name
order by average_salary desc

----------------------------------------
Employees joined in the last 1 year

select first_name,last_name,hire_date
from employees
where hire_date>=date_sub(curdate(),interval 1 year)

----------------------------------------
Department with the most employees

select d.dept_name,count(e.emp_id)as emp_count
from employees as e
join departments as d on e.dept_id=d.dept_id
group by d.dept_name
order by emp_count desc
limit 1

----------------------------------------
Total salary expense per department (including bonus)

select d.dept_name,
round(sum(s.salary+s.bonus),2) as total_expense
from employees as e
join departments as d on e.dept_id=d.dept_id
join salaries as s on e.emp_id=s.emp_id
group by d.dept_name
order by total_expense desc

-------------------------------------------
Employee project participation

SELECT 
    e.first_name,
    e.last_name,
    d.dept_name,
    COUNT(p.project_id) AS total_project
FROM employees AS e
JOIN departments AS d ON e.dept_id = d.dept_id
JOIN projects AS p ON e.dept_id = p.dept_id
GROUP BY e.emp_id, e.first_name, e.last_name, d.dept_name
ORDER BY total_project DESC;
-------------------------------------------------------------------
working days per project

select p.project_name,
p.start_date,
p.end_date,
datediff(p.end_date,p.start_date) as total_days
from projects as p
-------------------------------------------------------------
Find employees earning above their department’s average salary

SELECT
    e.first_name,
    e.last_name,
    d.dept_name,
    s.salary
FROM employees AS e
JOIN departments AS d 
    ON e.dept_id = d.dept_id
JOIN salaries AS s 
    ON e.emp_id = s.emp_id
WHERE s.salary > (
    SELECT AVG(s2.salary)
    FROM employees AS e2
    JOIN salaries AS s2 
        ON e2.emp_id = s2.emp_id
    WHERE e2.dept_id = e.dept_id
)
-----------------------------------------------------------------
Calculate yearly salary expenditure trend

select year(pay_date) as year,
round(sum(salary+bonus),2) as total
from salaries
group by year(pay_date)
order by year
----------------------------------------------------
List_employees working in departments located in Chennai

select e.first_name,e.last_name,d.dept_name,d.location
from employees as e
join departments as d on  e.dept_id=d.dept_id
where d.location ='Chennai'


---------------------------------------------------------
