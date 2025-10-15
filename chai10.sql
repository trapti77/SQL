create database AKSU;
use AKSU;
create table course(
id int primary key,
name varchar(100)
);
create table student(
id int primary key,
st_name varchar(100),
age int check(age>=18),
college_name varchar(100) default("IIT"),
course_id int,
foreign key (course_id)
references course(id)
);
/*foreign key constraints
alter table student add constraint foreign_key foreign key(course_id) references course(id);*/
drop table student;
select * from student;
select * from course;
insert into course(id,name) values(100,"CSE");
insert into course(id,name) values(200,"AI");
insert into student(id,st_name,age,course_id) values(1,"trapti",21,100);
insert into student(id,st_name,age,course_id) values(2,"trapti",21,200);

alter table student rename column college_name to col_name;
alter table student add column marks int;
alter table student drop column marks;

/*Truncate command command*/
select * from course;
truncate table course;

update student set st_name='patel' where id=2;
delete from student where id=2;

/*Transaction controll langusge*/

start transaction;
insert into student(id,st_name,age,course_id)  values(3,"tp",22,200);
savepoint s1;
insert into student(id,st_name,age,course_id)  values(4,"tp",22,200);
savepoint s2;
insert into student(id,st_name,age,course_id)  values(5,"tp",22,100);
savepoint s3;
select * from student;
rollback to s1;
insert into student(id,st_name,age,course_id)  values(5,"tp",22,100);
rollback;
insert into student(id,st_name,age,course_id)  values(5,"tp",22,100);
commit;
rollback;

/* data control language*/



