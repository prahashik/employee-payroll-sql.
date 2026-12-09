CREATE DATABASE IF NOT EXISTS employee_payroll;
USE employee_payroll;
CREATE TABLE departments (department_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL UNIQUE);
CREATE TABLE employees (employee_id INT PRIMARY KEY, name VARCHAR(80) NOT NULL, department_id INT NOT NULL, manager_id INT, hire_date DATE NOT NULL, salary DECIMAL(10,2) NOT NULL CHECK(salary > 0), FOREIGN KEY(department_id) REFERENCES departments(department_id), FOREIGN KEY(manager_id) REFERENCES employees(employee_id));
CREATE TABLE payroll (payroll_id INT PRIMARY KEY, employee_id INT NOT NULL, pay_month DATE NOT NULL, bonus DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(bonus >= 0), deduction DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(deduction >= 0), base_pay DECIMAL(10,2) NOT NULL CHECK(base_pay > 0), FOREIGN KEY(employee_id) REFERENCES employees(employee_id), UNIQUE(employee_id,pay_month));
CREATE VIEW payroll_summary AS SELECT p.payroll_id,e.name,p.pay_month,p.base_pay,p.bonus,p.deduction,p.base_pay+p.bonus-p.deduction AS net_pay FROM payroll p JOIN employees e ON p.employee_id=e.employee_id;
