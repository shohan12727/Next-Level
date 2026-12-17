-- about null 
-- when are are using null we have to work with "is" we should not work with <> and others 
select * from students where email <> null;
select * from students where email is not null;

-- about coalesce
select coalesce (null, null , 2, 3);
select coalesce(email, 'Not Provided'), * from students;



