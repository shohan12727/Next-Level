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

select country from students;



