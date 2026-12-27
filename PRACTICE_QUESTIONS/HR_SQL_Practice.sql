-- find the employees earning more then the average salary.

use hr;

select * from employees e 
where
e.salary >  (select avg (salary) from employees);

-- find employees earning more then their departments average.

select * from employees e1
where
e1.salary >  
(select avg (salary) from employees e2 where e2.department_id=e1.department_id);

-- find employees earning higher salary in their department

SELECT *
FROM employees e
WHERE e.salary =
(
    SELECT MAX(salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- find the employees who earn more then their manager

-- select * from employees e1 
-- where e1.salary >
-- (select salary from employees e2 where e2.employees_id = e1.manager_id);

-- Find employees earning the highest salary in their department

SELECT *
FROM employees e
WHERE e.salary =
(
    SELECT MAX(salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- using joins

SELECT e.*
FROM employees e
JOIN
(
    SELECT department_id, MAX(salary) AS max_salary
    FROM employees
    GROUP BY department_id
) e2
ON e.department_id = e2.department_id
AND e.salary = e2.max_salary;

-- country wise count of employees 

select c.country_name,
inner join departments d 
on e.department_id = d.department_id
inner join locations 1
on
dd.location_id = 1.location_id
inner join countries c
on 
1.country_id = c.country_id
group by
c.country_id;



select
c.country_name,
sum(e.salary) as 'total salary'
from 
employees e
inner join departments d 
on 
e.department_id = d.department_id
inner join locations 1
on
dd.location_id = 1.location_id
inner join countries c
on 1.country_id = c.country_id
group by
c.country_id;

-- departments with most employees

select d.department_name, count(*) as 'emp_count' from employees e
inner join departments d
on e.department_id = d.department_id
group by e.department_id
order by emp_count desc limit 1 ;

-- employees with highest job title

select j.job_title, count(e.job_id) as emp_count from employees e 
inner join jobs j 
on e.job_id = j.job_id
group by e.job_id
order by emp_count desc limit 1;

-- return department which are present 

select * from departments d 
where  
exists(select 1 from employees e where e.department_id = d.department_id) ; 
 
-- Dense rank()

select 
e.first_name, 
salary, 
row_number() over(order by salary desc) as row_num, 
rank() over(order by salary desc) as rnk, 
dense_rank() over(order by salary desc) as dense_rnk  
from
employees e; 
 






