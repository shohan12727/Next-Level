-- create table 


create table employee (
  id serial,
  name varchar(100),
  age int
);
-- renaming table
 alter table employe rename to employee

-- Add column 
ALTER TABLE employee
ADD COLUMN email varchar(50);


-- drop a column 
alter table employee drop column email;


-- column name rename 
alter table employee rename column name to user_name;

-- modify the constraint 
ALTER TABLE employee
ALTER COLUMN user_name type varchar(50);

-- add constraint 
alter table employee alter column email set not null;

-- drop constraint
alter table employee alter column email drop not null;




--------------------------------------------------------------------------------


-- distinct 

select distinct country from students;


-- filtering 
select first_name, age, country, course from students where country = 'Thailand';

-- or operator 
select * from students where country = 'Nepal' or country = 'Bangladesh';

--multiple condition
select * from students where grade = 'A' or grade= 'B' and (course = 'Mathematics' or course= 'Physics');

-- condition (and)
select * from students where country = 'Nepal' and age = 21;

-- condition operators
-- greater than , equal operator 
select * from students 
where age >= 20;





