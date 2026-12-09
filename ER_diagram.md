# Entity relationship diagram

```mermaid
erDiagram
 DEPARTMENTS ||--o{ EMPLOYEES : contains
 EMPLOYEES ||--o{ PAYROLL : receives
 EMPLOYEES o|--o{ EMPLOYEES : manages
 DEPARTMENTS {
 int department_id PK
 varchar name
 }
 EMPLOYEES {
 int employee_id PK
 varchar name
 int department_id FK
 int manager_id FK
 date hire_date
 decimal salary
 }
 PAYROLL {
 int payroll_id PK
 int employee_id FK
 date pay_month
 decimal bonus
 decimal deduction
 decimal base_pay
 }
```
