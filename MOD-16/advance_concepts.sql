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

create procedure delete_emp_byid(emp_id int)
language plpgsql
as 
$$
begin 
    delete from employee where id = emp_id;
end;
&&

call delete_emp_byid(4)



create procedure increase_low_salary(department_name varchar(50))
language plpgsql
as 
$$
    declare 
    avg_salary int;
begin 
    select avg(salary) from employees 
    where department = department_name;

    update employees set salary = salary * 1.1
    where department = department_name and salary < avg_salary

end;
$$

call increase_low_salary('HR')

