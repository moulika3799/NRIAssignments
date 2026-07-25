CREATE TABLE Employee_Manager (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    position VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE
);

INSERT INTO Employee_Manager (emp_id, emp_name, email, position, department, salary, hire_date)
VALUES
(1, 'Anya Sharma', 'anya.sharma@example.com', 'Software Engineer', 'IT', 75000, '2022-03-15'),
(2, 'Ravi Kumar', 'ravi.kumar@example.com', 'HR Manager', 'HR', 68000, '2021-07-10'),
(3, 'Priya Mehta', 'priya.mehta@example.com', 'Data Analyst', 'Analytics', 72000, '2023-01-05'),
(4, 'Arjun Reddy', 'arjun.reddy@example.com', 'Team Lead', 'IT', 95000, '2020-11-20'),
(5, 'Sneha Iyer', 'sneha.iyer@example.com', 'Marketing Executive', 'Marketing', 60000, '2022-06-01'),
(6, 'Vikram Singh', 'vikram.singh@example.com', 'DevOps Engineer', 'IT', 80000, '2021-09-12'),
(7, 'Meera Nair', 'meera.nair@example.com', 'Finance Officer', 'Finance', 70000, '2020-02-18'),
(8, 'Karan Patel', 'karan.patel@example.com', 'Sales Manager', 'Sales', 85000, '2019-12-03'),
(9, 'Divya Joshi', 'divya.joshi@example.com', 'Business Analyst', 'Analytics', 73000, '2023-04-25'),
(10, 'Rahul Verma', 'rahul.verma@example.com', 'Intern', 'IT', 30000, '2024-01-10'),
(11, 'Neha Kapoor', 'neha.kapoor@example.com', 'UI Designer', 'Design', 65000, '2022-08-14'),
(12, 'Siddharth Rao', 'siddharth.rao@example.com', 'Project Manager', 'Operations', 100000, '2018-05-30'),
(13, 'Aditi Jain', 'aditi.jain@example.com', 'Content Writer', 'Marketing', 55000, '2023-02-11'),
(14, 'Manish Gupta', 'manish.gupta@example.com', 'Database Admin', 'IT', 82000, '2019-09-07'),
(15, 'Pooja Desai', 'pooja.desai@example.com', 'Recruiter', 'HR', 58000, '2021-12-22');

INSERT INTO Employee_Manager (emp_id, emp_name, email, position, department, salary, hire_date)
VALUES (16, 'Rajesh Khanna', 'rajesh.khanna@example.com', 'QA Engineer', 'IT', 72000, '2024-05-01');

SELECT * FROM Employee_Manager WHERE department = 'IT';

UPDATE Employee_Manager
SET salary = 90000, position = 'Senior Software Engineer'
WHERE emp_id = 1;

DELETE FROM Employee_Manager WHERE emp_id = 10;

SELECT * FROM Employee_Manager ORDER BY emp_id DESC;
