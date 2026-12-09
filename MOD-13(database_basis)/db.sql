-- create database school;
-- drop database school;

-- create table students (
--   id serial,
--   name varchar(50),
--   age int,
--   isActive boolean,
--   dob date
-- );

-- drop table students;

-- drop table if exists students;


-- These are constrants

-- Primary key (unique identifier)
-- NOT NULL (must have a value)
-- check (condition must be true)
-- default (auto value is not given) 
-- foreign key (must exist in another table)



-- Example 


create table students (
    id serial primary key,
  username varchar(50),
  email varchar(100) unique,
  age smallint check (age >= 18),
  isActive boolean default true
);


-- another syntax 


create table if not exists students (
  id serial,
  username varchar(50),
  email varchar(100),
  age smallint check (age >= 18),
  isActive boolean default true,
  primary key (username, email),
  unique (username,email)
);




-- create a table 
create table person (
  id serial primary key,
  username varchar(50) unique,
  email varchar(100) unique,
  age int check (age >= 20),
  isActive boolean default true
);
-- single row insert 
insert into
  person (id, username, email, age, isActive)
values
  (2, 'king2', 'aishohan002@gmail.com', 22, true);
-- multi row insert 
insert into
  person ( username, email, age, isActive)
values
  ('king02', 'king001@gmail.com', 22, true),
  ('king3', 'king002@gmail.com', 30, false),
  ('king4', 'king003@gmail.com', 40, true);
-- without column insert
insert into
  person
values
  (100, 'king0002', 'king00122@gmail.com', 22, true);
