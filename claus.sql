create database college;
use college;
create table student(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL
);
INSERT INTO student VALUES(1,"TRAPTI",18);
INSERT INTO student VALUES(2,"SS",17);
SELECT *FROM student;