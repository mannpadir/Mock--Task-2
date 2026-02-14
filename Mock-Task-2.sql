CREATE TABLE project (proj_id INT PRIMARY KEY, proj_name VARCHAR(50), proj_status VARCHAR(10));
CREATE TABLE employee (emp_id INT PRIMARY KEY, emp_name VARCHAR(50), department VARCHAR(50), salary INT, proj_id INT );


INSERT INTO employee VALUES
(101, 'Amit', 'IT', 70000, 1),
(102, 'Neha', 'HR', 85000, 2),
(103, 'Rahul', 'IT', 90000, 1),
(104, 'Pooja', 'Finance', 85000, 3),
(105, 'Karan', 'IT', 75000, 2),
(106, 'Sneha', 'HR', 95000, 3),
(107, 'Vikas', 'Finance', 90000, 1);

INSERT INTO project VALUES
(1, 'AI System', 'YTS'),
(2, 'Payroll App', 'NTS'),
(3, 'Data Migration', 'YTS');

select salary from employee order by salary desc limit 1 offset 1

--Q-1
select max(salary) from employee where salary < (select max(salary) from employee) 

--Q-2
select max(salary) from employee where salary < (select max(salary) from employee where salary < (select max(salary) from employee) )

--Q-3
select * from employee e join project p on e.proj_id = p.proj_id where proj_status ='YTS'

--Q-4
select * from (select emp_id, emp_name, salary, lag(salary) over(order by emp_id) as pre_salary from employee) new_table where salary > pre_salary

















