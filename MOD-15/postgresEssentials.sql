-- about null 
-- when are are using null we have to work with "is" we should not work with <> and others 
select * from students where email <> null;
select * from students where email is not null;

-- about coalesce
select coalesce (null, null , 2, 3);
select coalesce(email, 'Not Provided'), * from students;

-- limit and  offset
select * from students limit 5 offset 5 * 0;
select * from students limit 5 offset 5 * 1;
select * from students limit 5 offset 5 * 2;

-- update 
update students set email = 'default@gmail.com' where email is null;
update students set email = 'default@gmail.com' where email like 'a%';

--about delete 
delete * from students where  grade = 'c' ;
delete from students where age > 20 and grade = 'B+';

-- group by 
select * from students group by country 
select grade, count(*) from students group by grade;

-- foreign key (makes relation between two table)
create table users(
  id serial primary key,
  username varchar(25) not null
)
create table posts(
    id serial primary key,
    title text not null,
    user_id int references "users"(id)
)

-- join (inner join, outer join, left join, right join, full join)
select title, username from posts join users
 on posts.user_id = users.id;
-- (context pass)
select posts.id, title, username from posts join
 users on posts.user_id = users.id; 






