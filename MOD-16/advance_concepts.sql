-- subQuery (query inside a query)

-- find highest salary 
select max(salary) from employees

-- find which employee gets the highest salary 
select * from employees where salary = (select max(salary) from employee)

-- find employee who earn more than the average salary 
select * from employees where salary > (select avg(salary) from employees)

-- name of the employee who gets the highest salary in HR department 
select * from employees 
where salary = (
    select max(salary) from employees 
    where department = 'HR'
)

-- function 
create function emp_count()
returns int
language sql
as 
$$
 select count(*) from employees
$$

select emp_count()


-- procedure 


