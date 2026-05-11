create table employees (
    emp_id serial PRIMARY KEY,
    fname VARCHAR(100) not null,
    lname VARCHAR(100) not null,
    email VARCHAR(100) not null UNIQUE,
    dept VARCHAR(50),
    salary decimal(10,2) default 30000.00,
    hire_date DATE not null default current_date
);

INSERT INTO employees 
(emp_id, fname, lname, email, dept, salary, hire_date)
VALUES
(1, 'Raj', 'Sharma', 'raj.sharma@example.com', 'IT', 50000, '2020-01-15'),
(2, 'Priya', 'Singh', 'priya.singh@example.com', 'HR', 45000, '2019-03-22'),
(3, 'Arjun', 'Verma', 'arjun.verma@example.com', 'IT', 55000, '2021-06-01'),
(4, 'Suman', 'Patel', 'suman.patel@example.com', 'Finance', 60000, '2018-07-30'),
(5, 'Kavita', 'Rao', 'kavita.rao@example.com', 'HR', 47000, '2020-11-10'),
(6, 'Amit', 'Gupta', 'amit.gupta@example.com', 'Marketing', 52000, '2020-09-25'),
(7, 'Neha', 'Desai', 'neha.desai@example.com', 'IT', 48000, '2019-05-18'),
(8, 'Rahul', 'Kumar', 'rahul.kumar@example.com', 'IT', 53000, '2021-02-14'),
(9, 'Anjali', 'Mehta', 'anjali.mehta@example.com', 'Finance', 61000, '2018-12-03'),
(10, 'Vijay', 'Nair', 'vijay.nair@example.com', 'Marketing', 50000, '2020-04-12');

SELECT * FROM employees
WHERE emp_id=5;

select * from employees
where dept='HR' or dept='Finance'


select * from employees
where dept='IT' and salary>50000

SELECT * FROM employees
where dept in ('IT','Finance','HR');

SELECT * FROM employees
where dept not in ('IT','Finance','HR');

SELECT * FROM employees
where salary between 50000 and 60000;


SELECT distinct dept
FROM employees ;

select * from employees 
order by fname;


SELECT * FROM employees
limit 3;

Select * FROM employees 
WHERE fname LIKE '%A%';


Select * FROM employees 
where dept like '_a';

SELECT COUNT(*) FROM employees;

SELECT COUNT(*) 
FROM employees
WHERE dept = 'IT';

SELECT SUM(salary) 
FROM employees;

SELECT SUM(salary)
FROM employees
WHERE dept = 'HR';

SELECT AVG(salary)
FROM employees
WHERE dept = 'IT';

SELECT MIN(salary)
FROM employees;

SELECT MAX(salary)
FROM employees;

Select dept, count(emp_id) FROM employees group by dept;

Select dept, sum(salary) FROM employees group by dept;


select concat(fname, lname) as Fullname , dept from employees;


select concat(fname,' ', lname) as Fullname , dept from employees;

select concat_ws(' ',fname, lname) as Fullname , dept from employees;

select concat_ws('-',fname, lname) as Fullname , dept from employees;

select substring('hello buddy',1,6);

select substring('hello buddy',4,8);


select replace(dept,'IT','TECH') from employees;

select reverse(fname) from employees;

select length(fname) from employees;

select * from employees where length(fname) > 5;

select upper(fname) from employees;

select lower(fname) from employees;

select left('HELLO WORLD',4);

select RIGHT('HELLO WORLD',4);

SELECT length('      Alright    ');

select length(trim('   Alright    '));

select position('om' in 'Thomas');

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO departments
VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Marketing', 'Hyderabad');

ALTER TABLE employees
ADD COLUMN dept_id INT;

UPDATE employees SET dept_id = 1 WHERE dept = 'IT';

UPDATE employees SET dept_id = 2 WHERE dept = 'HR';

UPDATE employees SET dept_id = 3 WHERE dept = 'Finance';

UPDATE employees SET dept_id = 4 WHERE dept = 'Marketing';


SELECT e.fname, e.lname, d.location
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;


SELECT 
    e.emp_id,
    e.fname,
    e.salary,
    d.dept,
    d.location
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.fname, d.location
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.fname, d.dept
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.fname, d.dept
FROM employees e
FULL JOIN departments d
ON e.dept_id = d.dept_id;


SELECT d.location, AVG(e.salary)
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.location;
