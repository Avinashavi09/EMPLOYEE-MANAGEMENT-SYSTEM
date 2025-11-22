# Employee Management System (SQL Server)

A comprehensive employee management database system demonstrating T-SQL and database design skills.

## Project Overview
This project includes a normalized database schema for managing employees, departments, payroll, and attendance tracking with automated processes.

## Features
- **Normalized Schema**: Proper table relationships with foreign keys
- **Stored Procedures**: Automated salary updates and employee queries
- **Triggers**: Automatic attendance auditing
- **Indexes**: Performance optimization
- **Complex Queries**: Business intelligence reporting

## Tables
- **Departments**: Department information
- **Employees**: Employee details with department assignment
- **Payroll**: Salary records and history
- **Attendance**: Daily attendance tracking
- **Attendance_Audit**: Automatic audit trail

## Stored Procedures
- `UpdateEmployeeSalary`: Update salary and log to payroll
- `GetEmployeeDetails`: Retrieve employee full details with department

## How to Run
1. Open SQL Server Management Studio
2. Create a new query
3. Copy and paste the SQL script
4. Run all queries
5. Test procedures and queries

## Technologies Used
- SQL Server Express 2019+
- T-SQL stored procedures
- Database triggers
- Performance indexing
- SQL joins and aggregations
