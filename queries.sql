USE employee_payroll;
-- 1. All employees
SELECT * FROM employees;
-- 2. Salary filter
SELECT name,salary FROM employees WHERE salary > 45000;
-- 3. Sort salaries
SELECT name,salary FROM employees ORDER BY salary DESC;
-- 4. Unique departments
SELECT DISTINCT department_id FROM employees;
-- 5. Salary range
SELECT name FROM employees WHERE salary BETWEEN 40000 AND 60000;
-- 6. Pattern matching
SELECT name FROM employees WHERE name LIKE 'A%';
-- 7. Employee count
SELECT COUNT(*) AS employee_count FROM employees;
-- 8. Average salary
SELECT AVG(salary) AS average_salary FROM employees;
-- 9. Minimum and maximum salary
SELECT MIN(salary),MAX(salary) FROM employees;
-- 10. Department salary totals
SELECT department_id,SUM(salary) FROM employees GROUP BY department_id;
-- 11. Departments with multiple employees
SELECT department_id,COUNT(*) FROM employees GROUP BY department_id HAVING COUNT(*) > 1;
-- 12. Inner join
SELECT e.name,d.name AS department FROM employees e JOIN departments d ON e.department_id=d.department_id;
-- 13. Include empty departments
SELECT d.name,COUNT(e.employee_id) FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.name;
-- 14. Self join for managers
SELECT e.name,m.name AS manager FROM employees e LEFT JOIN employees m ON e.manager_id=m.employee_id;
-- 15. Above average salary
SELECT name,salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
-- 16. Second highest distinct salary
SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);
-- 17. Employees without November payroll
SELECT e.name FROM employees e WHERE NOT EXISTS (SELECT 1 FROM payroll p WHERE p.employee_id=e.employee_id AND p.pay_month='2026-11-01');
-- 18. Payroll view
SELECT * FROM payroll_summary;
-- 19. Monthly net payroll
SELECT pay_month,SUM(net_pay) FROM payroll_summary GROUP BY pay_month;
-- 20. Salary bands
SELECT name,CASE WHEN salary >= 65000 THEN 'Senior band' WHEN salary >= 45000 THEN 'Mid band' ELSE 'Entry band' END AS salary_band FROM employees;
-- 21. Rank salaries
SELECT name,salary,DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank FROM employees;
-- 22. Rank within departments
SELECT name,department_id,RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS dept_rank FROM employees;
-- 23. Department average alongside employee salary
SELECT name,salary,AVG(salary) OVER (PARTITION BY department_id) AS dept_average FROM employees;
-- 24. Running payroll total
SELECT pay_month,payroll_id,net_pay,SUM(net_pay) OVER (PARTITION BY pay_month ORDER BY payroll_id) AS running_total FROM payroll_summary;
-- 25. Recent hires
SELECT name,hire_date FROM employees WHERE hire_date >= '2025-01-01';
-- 26. Top three salaries
SELECT name,salary FROM employees ORDER BY salary DESC LIMIT 3;
-- 27. Department highest earners
SELECT e.name,e.salary FROM employees e WHERE e.salary=(SELECT MAX(x.salary) FROM employees x WHERE x.department_id=e.department_id);
-- 28. Insert example (rolled back)
START TRANSACTION;
INSERT INTO employees VALUES (9,'Demo',4,NULL,'2026-12-01',30000);
-- 29. Update example
UPDATE employees SET salary=32000 WHERE employee_id=9;
-- 30. Delete example
DELETE FROM employees WHERE employee_id=9;
ROLLBACK;
