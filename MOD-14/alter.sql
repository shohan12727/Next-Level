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

 select * from students where country != 'Nepal';

 -- <> (not equal to)

--between 
select * from students where age between 20 and 22;

-- unique age 
select distinct age from students;

select * from students where country = 'Bangladesh' or country = 'India' or country = 'Nepal'
-- another way or writing this (using in)
select * from students where country is ('Bangladesh','Nepal','India');

-- search with keyword (using like)
select * from students where first_name like 'A%';
-- a and tarpor ekta letter ache 
select * from students where first_name like '%a_';  

-- like case sensitive Ilike case-insensitive 

-- not operator and function(scaler)
select first_name, dob, age from students where not country = 'Bangladesh'

select upper(first_name) as first_name_as_upper from students;
select lower(first_name) as first_name_as_upper from students;
select concat(first_name,last_name) as "Full Name", age, country from students;

-- aggregate function 
-- avg, max, min, sum, count 
select avg(age) as age_avarage from students;
select max(age) from students;
select min(age) from students;
select sum(age) from students;
select count(first_name) from students;
select count(*) from students;

