# Employee Management and Payroll System

A MySQL 8.0 practice project using fictional employee and payroll records. It demonstrates relational database design and 30 SQL exercises, including joins, subqueries, aggregation, views, window functions and transactional CRUD.

## Run
In MySQL Workbench, execute schema.sql, data.sql, then queries.sql in order on a fresh database. Load sample data once. No frontend is required.

## Database design
See [ER diagram](ER_diagram.md). Departments have many employees; employees have many payroll records and optionally reference another employee as manager. Payroll stores historical base pay separately from current salary.

The sample dataset contains 4 departments, 8 employees and 8 payroll records. Sales has no employees; Dev has no November payroll. These cases demonstrate outer joins and missing-record queries.

The CRUD demonstration rolls back its changes. This is a learning project, not production payroll software; tax rules and authentication are outside scope.

## Validation
SQL exercises were checked using SQLite-compatible execution; execution on a live MySQL 8.0 server has not been verified.
