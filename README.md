# 🧑‍💼 Employee Management System (MySQL Project)

## 📘 Overview
The **Employee Management System** is a SQL-based project designed to manage employee, department, salary, and project data efficiently.  
It includes **schema creation** and **analytical queries** that help in understanding workforce distribution, salary trends, and department-level insights.

---

## 🏗️ Database Structure

### 1. `departments`
| Column | Type | Description |
|---------|------|-------------|
| dept_id | INT | Primary key, unique department ID |
| dept_name | VARCHAR(100) | Department name |
| location | VARCHAR(100) | Location of department |

### 2. `employees`
| Column | Type | Description |
|---------|------|-------------|
| emp_id | INT | Primary key, unique employee ID |
| first_name | VARCHAR(50) | Employee’s first name |
| last_name | VARCHAR(50) | Employee’s last name |
| gender | CHAR(1) | Gender (M/F) |
| hire_date | DATE | Joining date |
| dept_id | INT | Foreign key referencing departments |
| job_title | VARCHAR(100) | Employee’s role or designation |

### 3. `salaries`
| Column | Type | Description |
|---------|------|-------------|
| salary_id | INT | Primary key |
| emp_id | INT | Foreign key referencing employees |
| salary | DECIMAL(10,2) | Monthly salary |
| bonus | DECIMAL(10,2) | Additional bonus |
| pay_date | DATE | Payment date |

### 4. `projects`
| Column | Type | Description |
|---------|------|-------------|
| project_id | INT | Primary key |
| project_name | VARCHAR(150) | Project name |
| dept_id | INT | Foreign key referencing departments |
| start_date | DATE | Project start date |
| end_date | DATE | Project end date |

---

## 📊 Key Queries & Insights

| Feature | Description |
|----------|--------------|
| 🔝 **Top 5 Highest Paid Employees** | Lists top earners with their salary details |
| 💰 **Average Salary by Department** | Calculates average salary across departments |
| 🕐 **Recently Joined Employees** | Finds employees who joined in the last year |
| 🏢 **Department with Most Employees** | Identifies the largest department |
| 💵 **Total Salary Expense per Department** | Shows total salary + bonus expenditure |
| 🧑‍🤝‍🧑 **Employee Project Participation** | Counts projects handled by each employee |
| 📅 **Project Working Days** | Calculates duration of each project |
| ⚖️ **Above-Average Earners** | Finds employees earning above their department’s average |
| 📈 **Yearly Salary Expenditure Trend** | Tracks salary + bonus trend over the years |
| 📍 **Employees in Chennai** | Lists employees working in Chennai-based departments |

---

## ⚙️ How to Use

1. Open MySQL or any SQL-compatible RDBMS.
2. Run the SQL script file:
   ```sql
   SOURCE Employee management system.sql;
