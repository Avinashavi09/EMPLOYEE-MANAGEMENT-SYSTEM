USE EmployeeManagementDB;
GO

-- Create Departments Table
CREATE TABLE Departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL
);
GO

-- Create Employees Table
CREATE TABLE Employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(100),
  dept_id INT,
  salary DECIMAL(10,2),
  join_date DATE,
  FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
GO

-- Create Payroll Table
CREATE TABLE Payroll (
  payroll_id INT PRIMARY KEY IDENTITY(1,1),
  emp_id INT,
  salary DECIMAL(10,2),
  pay_date DATE,
  FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);
GO

-- Create Attendance Table
CREATE TABLE Attendance (
  attendance_id INT PRIMARY KEY IDENTITY(1,1),
  emp_id INT,
  attendance_date DATE,
  status VARCHAR(10),
  FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);
GO

-- Insert Departments
INSERT INTO Departments VALUES (1, 'Human Resources');
INSERT INTO Departments VALUES (2, 'IT Security');
INSERT INTO Departments VALUES (3, 'Finance');
GO

-- Insert Employees
INSERT INTO Employees VALUES (101, 'Avinash Kumar', 2, 60000, '2024-01-15');
INSERT INTO Employees VALUES (102, 'Priya Sharma', 1, 55000, '2024-03-10');
INSERT INTO Employees VALUES (103, 'Rahul Verma', 2, 70000, '2023-11-20');
INSERT INTO Employees VALUES (104, 'Sneha Reddy', 3, 65000, '2024-05-05');
GO

-- Insert Payroll Records
INSERT INTO Payroll (emp_id, salary, pay_date) VALUES (101, 60000, '2025-11-01');
INSERT INTO Payroll (emp_id, salary, pay_date) VALUES (102, 55000, '2025-11-01');
INSERT INTO Payroll (emp_id, salary, pay_date) VALUES (103, 70000, '2025-11-01');
GO

-- Insert Attendance Records
INSERT INTO Attendance (emp_id, attendance_date, status) VALUES (101, '2025-11-20', 'Present');
INSERT INTO Attendance (emp_id, attendance_date, status) VALUES (102, '2025-11-20', 'Present');
INSERT INTO Attendance (emp_id, attendance_date, status) VALUES (103, '2025-11-20', 'Absent');
INSERT INTO Attendance (emp_id, attendance_date, status) VALUES (104, '2025-11-21', 'Present');
GO

-- Stored Procedure: Update Employee Salary
CREATE PROCEDURE UpdateEmployeeSalary
  @p_emp_id INT,
  @p_new_salary DECIMAL(10,2)
AS
BEGIN
  -- Update employee salary
  UPDATE Employees 
  SET salary = @p_new_salary 
  WHERE emp_id = @p_emp_id;
  
  -- Add payroll record
  INSERT INTO Payroll (emp_id, salary, pay_date)
  VALUES (@p_emp_id, @p_new_salary, CAST(GETDATE() AS DATE));
  
  PRINT 'Salary updated successfully!';
END;
GO

-- Stored Procedure: Get Employee Details
CREATE PROCEDURE GetEmployeeDetails
  @p_emp_id INT
AS
BEGIN
  SELECT 
    e.emp_id,
    e.emp_name,
    d.dept_name,
    e.salary,
    e.join_date
  FROM Employees e
  JOIN Departments d ON e.dept_id = d.dept_id
  WHERE e.emp_id = @p_emp_id;
END;
GO

-- Create Audit Table for Attendance
CREATE TABLE Attendance_Audit (
  audit_id INT PRIMARY KEY IDENTITY(1,1),
  emp_id INT,
  attendance_date DATE,
  status VARCHAR(10),
  audit_timestamp DATETIME DEFAULT GETDATE()
);
GO

-- Create Trigger for Attendance Audit
CREATE TRIGGER trg_attendance_audit
ON Attendance
AFTER INSERT
AS
BEGIN
  INSERT INTO Attendance_Audit (emp_id, attendance_date, status)
  SELECT emp_id, attendance_date, status FROM inserted;
END;
GO

-- Create Indexes for Performance
CREATE INDEX idx_emp_dept ON Employees(dept_id);
CREATE INDEX idx_payroll_emp ON Payroll(emp_id);
CREATE INDEX idx_attendance_emp ON Attendance(emp_id);
CREATE INDEX idx_attendance_date ON Attendance(attendance_date);
GO

-- Sample Queries

-- 1. List employees with departments and salary
SELECT e.emp_id, e.emp_name, d.dept_name, e.salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
ORDER BY e.salary DESC;
GO

-- 2. Total payroll cost by department
SELECT d.dept_name, SUM(e.salary) as total_payroll, COUNT(e.emp_id) as emp_count
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;
GO

-- 3. Attendance summary per employee
SELECT e.emp_name, 
       COUNT(*) as total_days,
       SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) as present_days,
       SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) as absent_days
FROM Attendance a
JOIN Employees e ON a.emp_id = e.emp_id
GROUP BY e.emp_name;
GO

-- 4. Latest salary changes
SELECT e.emp_name, MAX(p.pay_date) as latest_pay_date, p.salary
FROM Payroll p
JOIN Employees e ON p.emp_id = e.emp_id
GROUP BY e.emp_name, p.salary;
GO
