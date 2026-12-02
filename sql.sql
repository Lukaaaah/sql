select *
from employees
where dept_id =1 
and salary>=40000


select *
from employees
 order by salary desc;
 
 select 
 sum(salary) as total_salary,
 avg(salary) as average_salary,
 max(salary) as highest_salary,
 min(salary) as lowest_salary
 from employees
 
 select 
 dept_id,
 count(*) as total_employees
 from employees
 group by dept_id;
 
USE knovista_practice;
SELECT
    Dept_Id,
    AVG(Salary) AS average_salary
FROM employees
GROUP BY Dept_Id
HAVING AVG(Salary) > 50000;



USE knovista_practice;

SELECT
    e.Dept_Id,
    e.Emp_name,
    e.Salary
FROM employees e
WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM employees e2
    WHERE e2.Dept_Id = e.Dept_Id
);



USE knovista_practice;

SELECT
    e.emp_id,
    e.Emp_name,
    e.Dept_Id,
    d.Dept_Name,
    e.Salary,
    e.Joining_date,
    e.Job_role,
    e.City
FROM employees e
INNER JOIN departments d
    ON e.Dept_Id = d.Dept_Id;


USE knovista_practice;

SELECT
    d.Dept_Id,
    d.Dept_Name,
    e.emp_id,
    e.Emp_name,
    e.Salary
FROM departments d
LEFT JOIN employees e
    ON d.Dept_Id = e.Dept_Id;
    
    
USE knovista_practice;

SELECT *
FROM employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM employees
);


USE knovista_practice;

SELECT MAX(Salary) AS second_highest_salary
FROM employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM employees
);


USE knovista_practice;

SELECT *
FROM employees
WHERE Dept_Id = (
    SELECT Dept_Id
    FROM employees
    WHERE Emp_name = 'Arun'
)
AND Emp_name <> 'Arun';



USE knovista_practice;

SELECT *
FROM employees
ORDER BY Salary DESC
LIMIT 5;


USE knovista_practice;

SELECT *
FROM employees
ORDER BY Salary DESC
LIMIT 5;



USE knovista_practice;

SELECT
    Dept_Id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY Dept_Id
HAVING COUNT(*) > 5;


USE knovista_practice;

SELECT
    d.Dept_Name,
    COUNT(e.emp_id) AS total_employees,
    AVG(e.Salary) AS average_salary,
    MAX(e.Salary) AS highest_salary
FROM departments d
LEFT JOIN employees e
    ON d.Dept_Id = e.Dept_Id
GROUP BY d.Dept_Id, d.Dept_Name
ORDER BY average_salary DESC;


