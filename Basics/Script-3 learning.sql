 use hr;
 
 show tables;
 desc employees;
 
 -- 01. all columns and all rows 
select * from employees;  

-- 02. specific columns and all rows 
select employee_id, first_name from employees; 
fffff
-- 03. restrict the number rows to 10 : limit is used to restrict the rows 
select * from employees limit 10; 

-- 04. get the last 10 employees using offset and limit. offset is used to specify the start  
select * from employees limit 50 offset 106; 

-- 05. order by is used for soring rows in asc or desc order 
select * from employees order by first_name ; 
select * from employees order by first_name desc; 

-- find an employee who has second highest salary 
select * from employees order by salary desc limit 1 offset 1;
-- sol 01 

-- rank or dense rank function 

-- distinct is used for getting the unique values 
select distinct first_name from employees e order by first_name ; 

-- where clause and operators 

 
-- get the employees who's salary is greater than 10000 
select * from employees where salary > 10000; 

 -- find  employees who' name starts with B 
select * from employees where  first_name like 'B%'; 

-- find  employees who' name ends with a 
select * from employees where  first_name like '%a'; 

-- find employees who salary is between 10000 and 15000 
select * from employees e where salary between 10000 and 15000; 

-- find employees who's first name starts with A and ends with a 
select * from employees e where first_name like 'A%' and first_name like '%a'; 

-- find the employees who were hired after 2000 
select * from employees where year(hire_date) >= 2000; 

desc employees;  

-- find employees whos' manager id is 100, 101, 102, 103 
select * from employees e where manager_id in (100,101,102,103); 

-- find employees who's first name starts with either A,B or C. 
select * from employees e where first_name in ('A%', 'B%','C%'); -- this wont work 

 select 

* 

from 

employees e 

where 

first_name like 'A%' 

or first_name like 'B%' 

or first_name like 'C%';  

 
select first_name as 'First Name' from employees e; 

 -- group by, aggregate functions, having clause 

select count(*) as total_records from employees e; -- number of rows including nulls 

select count(department_id) as total_records from employees e; -- Number of non-null values in a column 

select sum(salary) as total_salary from employees e ; 

select avg(salary) as total_salary from employees e ; 

select max(salary) as total_salary from employees e ; 

select min(salary) as total_salary from employees e ; 

 

 select distinct manager_id from employees e; -- 18 are managers out of 107 employees 

 -- find the manager and his/her count of reportees 

select 

e.manager_id as 'manager_id', 

count(*) as 'total_reportees' 

from 

employees e 

group by 

e.manager_id; 

 

-- find a manager who has highest number of reportees 

select 

e.manager_id, 

count(*) as 'reportees_count' 

from 

employees e 

group by 

e.manager_id 

order by 

reportees_count desc 

limit 1; 

 

 

-- number of employees hired per year 

select 

year(e.hire_date) as 'hired_year', 

count(*) as 'emp_count' 

from 

employees e 

group by 

hired_year 

;  

 

 

-- find a year in which most employees were hired. 

select 

year(e.hire_date) as 'hired_year', 

count(*) as 'emp_count' 

from 

employees e 

group by 

hired_year 

order by emp_count desc limit 1; 

 

-- 01. Find the duplicate first names.
SELECT
    e.first_name,
    COUNT(*) AS 'frequency'
FROM employees e
GROUP BY e.first_name
HAVING frequency > 1;


-- 02. Number of employees in each department
SELECT
    e.department_id,
    COUNT(*) AS 'count_emp'
FROM employees e
GROUP BY e.department_id;


-- 03. Total, average, min and max salary per department
SELECT
    e.department_id,
    SUM(e.salary) AS 'Total',
    AVG(e.salary) AS 'Average',
    MIN(e.salary) AS 'Minimum',
    MAX(e.salary) AS 'Maximum'
FROM employees e
GROUP BY e.department_id;


-- 04. Number of employees per job within each department
SELECT
    department_id,
    job_id,
    COUNT(*) AS 'emp_count'
FROM employees e
GROUP BY department_id, e.job_id
ORDER BY department_id;


-- 05. Number of employees hired each year
SELECT
    YEAR(e.hire_date),
    COUNT(*) AS 'emp_count'
FROM employees e
GROUP BY YEAR(e.hire_date);


-- 06. Number of direct reports per manager
SELECT
    e.manager_id,
    COUNT(*) AS 'reports'
FROM employees e
GROUP BY e.manager_id;


-- 07. Departments with more than 5 employees
SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees e2
GROUP BY department_id
HAVING total_employees > 5;


-- 08. Find duplicate salaries
SELECT
    salary,
    COUNT(*)
FROM employees e
GROUP BY salary
HAVING COUNT(*) > 1;


-- 09. Departments with an average salary above 8000
SELECT
    department_id,
    AVG(salary)
FROM employees e
GROUP BY department_id
HAVING AVG(salary) > 8000;


-- 10. Departments with more than 3 employees earning above 5000
SELECT
    department_id,
    COUNT(employee_id) AS 'emp_count'
FROM employees e
WHERE salary > 5000
GROUP BY department_id
HAVING COUNT(employee_id) > 3;


-- 11. Managers with at least 5 direct reports
SELECT
    e.manager_id,
    COUNT(*) AS 'reports'
FROM employees e
GROUP BY e.manager_id
HAVING reports >= 5;


-- 12. Years in which more than 10 employees were hired
SELECT
    YEAR(hire_date),
    COUNT(*)
FROM employees e
GROUP BY YEAR(hire_date)
HAVING COUNT(*) > 10;


-- 13. Departments where every employee earns more than 5000
SELECT
    department_id,
    COUNT(employee_id) AS 'emp_count'
FROM employees e
WHERE salary > 5000
GROUP BY department_id;


-- 
 
 
 
 
 
 
  

select 
e.employee_id, 
e.first_name, 
e.department_id, 
d.department_name 
from 
employees e 
Inner join departments d 
on 
e.department_id = d.department_id ; 
 
 
 
 
 
 USE hr;

SELECT * FROM employees;
SELECT COUNT(*) FROM employees;

-- 01. find all the employee name and the department name : left join : 106 

-- it will get all employees with or without department 
-- total employees = 107 
-- employee without department = 01 

select 
e.employee_id, 
e.first_name, 
e.department_id, 
d.department_name 
from 
employees e 
left join departments d 
on 
e.department_id = d.department_id ; 
 
 
  

-- 02. find all the employee name and the department name : inner join : 106 

select 
e.employee_id, 
e.first_name, 
e.department_id, 
d.department_name 
from 
employees e 
inner join departments d 
on 
e.department_id = d.department_id ; 

-- 03: right join : all the emp who are in department and departments name where no one works 

select 
e.employee_id, 
e.first_name, 
d.department_id, 
d.department_name 
from 
employees e 
right  join departments d 
on 
e.department_id = d.department_id ; 

-- 04. self join query : find employee name and its manager name 

select 
e.first_name as 'EmpName', 
m.first_name as 'ManagerName' 
from 
employees e 
inner join employees m 
on 
e.manager_id = m.employee_id ; 
 
-- find the department name and the count of employees. 

select 
e.department_id, 
d.department_name,  
count(*) as 'emp_count' 
from 
employees e 
inner join 
departments d  
on 
e.department_id = d.department_id 
group by 
e.department_id ; 

 -- find department name, count of emp 

select 
d.department_name,  
count(e.employee_id) as 'emp_count' 
from 
employees e 
right join 
departments d  
on 
e.department_id = d.department_id 
group by 
d.department_name ; 

-- manager_name count_male, count_female 

select 
e.manager_id, 
m.first_name,  
count(*) as 'emp_count' 
from 
employees e 
inner join employees m 
on 
e.manager_id = m.employee_id 
group by 
e.manager_id; 

 

 

 

 

 
 
 
 
 
 
 
 
 
 
 
 
 
 