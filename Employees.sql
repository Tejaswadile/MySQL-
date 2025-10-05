show databases;
create database company_db;
show databases;
use company_db;
create table departments(dept_id INT PRIMARY KEY,dept_name varchar(30),location varchar(30));
create table employees(emp_id INT PRIMARY KEY, name varchar(50),dept_id INT,salary DECIMAL(10,2),hire_date Date,city varchar(50), FOREIGN KEY (dept_id) REFERENCES departments(dept_id));

insert into departments(dept_id , dept_name , location) 
values('1', 'sales','pune'),
(2, 'Marketing', 'Mumbai'),
(3, 'Finance', 'Nagpur'),
(4, 'HR', 'Nashik'),
(5, 'IT', 'Pune'),
(6, 'Operations', 'Aurangabad');

INSERT INTO employees (emp_id, name, dept_id, salary, hire_date, city) VALUES
(101, 'Amit Sharma', 1, 65000, '2023-05-15', 'Pune'),
(102, 'Rohit Patil', 1, 48000, '2024-01-10', 'Pune'),
(103, 'Sneha Deshmukh', 2, 72000, '2022-07-25', 'Mumbai'),
(104, 'Priya Joshi', 3, 85000, '2021-03-12', 'Nagpur'),
(105, 'Karan Mehta', 4, 56000, '2023-08-01', 'Nashik'),
(106, 'Anjali Rao', 5, 95000, '2020-12-11', 'Pune'),
(107, 'Tushar Kale', 6, 43000, '2024-04-05', 'Aurangabad'),
(108, 'Riya Singh', 5, 87000, '2023-09-19', 'Pune'),
(109, 'Arjun Pawar', 2, 51000, '2022-10-23', 'Mumbai'),
(110, 'Deepa Patil', 3, 92000, '2021-06-30', 'Nagpur'),
(111, 'Neha Kulkarni', 1, 66000, '2024-03-15', 'Pune'),
(112, 'Sahil Desai', 4, 47000, '2023-11-09', 'Nashik'),
(113, 'Tanvi Ghosh', 6, 54000, '2022-05-25', 'Aurangabad'),
(114, 'Akash Nair', 5, 89000, '2023-02-20', 'Pune'),
(115, 'Vikas More', 2, 62000, '2024-07-17', 'Mumbai');

SELECT * FROM departments;
SELECT * FROM employees;
############################################################# BASIC QUESTIONS

# Display all employee details.
select * from employees;

#Show only the name, salary, and city of each employee.
select name,salary,city from employees;

# Find employees who earn more than ₹60,000.
select * from employees where salary>60000;

# List all employees who are from Pune.
select * from employees where city='pune';

#Find employees who work in the Sales department.
select e.name,e.salary,d.dept_name from employees e
join departments d on e.dept_id = d.dept_id
where d.dept_name='sales';

# Display all employees hired after 1st January 2023
select * from employees  WHERE hire_date > '2023-01-01';

#Show the top 5 highest-paid employees
select * from employees order by salary desc limit 5;

# Find employees whose name starts with the letter A
select * from employees where name like 'A%';

select * from employees where name like "t%";

# Display all employees sorted by their hire date (newest first)
select * from employees order by hire_date desc;

#Show all employees whose salary is between ₹50,000 and ₹80,000
select * from employees where salary between 50000 and 80000;

######################################################################################## INTERMEDIATE QUESTIONS

# Display employee names along with their department names
SELECT e.name, d.dept_name from employees e join departments d on e.dept_id = d.dept_id;

# Show the total number of employees in each department
select d.dept_name,count(e.emp_id) as total_employees 
from employees e 
join  departments d on e.dept_id = d.dept_id
Group by d.dept_name;

# Display departments having more than 2 employees
select d.dept_name,count(e.emp_id) as total_employees
from employees e
join departments d on e.dept_id = d.dept_id
Group by d.dept_name
having count(e.emp_id)>2;

# Show the highest-paid employee in each department
select d.dept_name, max(e.salary) as highest_salary
from employees e
join departments d on e.dept_id = d.dept_id
group by d.dept_name; 	

# Find the department and location for the employee named 'Amit Sharma'
select e.name,d.dept_name,d.location
from employees e
join departments d on e.dept_id = d.dept_id 
where e.name = 'Amit Sharma';


# Display all employees and their departments, even if they don’t have one assigned
select e.name , d.dept_name 
from employees e
join departments d on e.dept_id = d.dept_id;

SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

# Find employees whose salary is greater than the average salary of all employees

select name,salary from employees where salary > (select avg(salary) from employees);

# Show the total salary paid per department
select d.dept_name, sum(e.salary) as  total_salary
from employees e 
join departments d on e.dept_id = d.dept_id
Group by d.dept_name;

# Display the department name and number of employees working in Pune
select d.dept_name ,count(e.emp_id) as total_employees 
from employees e
join departments d on e.dept_id = d.dept_id
where e.city = "pune"
GROUP BY d.dept_name;

SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.city = 'Pune'
GROUP BY d.dept_name;


