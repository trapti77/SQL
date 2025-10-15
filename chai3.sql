CREATE DATABASE learner
USE learner

CREATE TABLE Course(
courseID INT AUTO_INCREMENT,
course_name VARCHAR(50) NOT NULL,
course_duration INT NOT NULL,
course_fee INT NOT NULL,
PRIMARY KEY(courseID)
)
DESC Course
INSERT INTO Course(course_name,course_duration,course_fee) VALUES("excel mastery course",5,20000);
INSERT INTO Course(course_name,course_duration,course_fee) VALUES("dsa interview prep",10,80000);
INSERT INTO Course(course_name,course_duration,course_fee) VALUES("SQL bootcapm",1,10000);
CREATE TABLE learners(
learner_id INT AUTO_INCREMENT,
learner_name VARCHAR(50) NOT NULL,
learner_lastname VARCHAR(50) NOT NULL,
learner_phonrNO VARCHAR(50) NOT NULL,
learner_email VARCHAR(50) NOT NULL,
learnerEnrollmentDate TIMESTAMP NOT NULL,
selectCourse INT NOT NULL,
yearofexperience INT NOT NULL,
learnerCompany VARCHAR(50) ,
sourceOfJoining VARCHAR(50) NOT NULL,
batch_start_Date TIMESTAMP NOT NULL,
lacation VARCHAR(100),
PRIMARY KEY(learner_id),
UNIQUE KEY(learner_email),
FOREIGN KEY(selectCourse) REFERENCES Course(courseID)
);
INSERT INTO learners(learner_name,learner_lastname,learner_phonrNO,learner_email,learnerEnrollmentDate,selectCourse,yearofexperience,
learnerCompany,sourceOfJoining,batch_start_Date,lacation) VALUES("tp","patel","339299004","tp123@gmail.com","2024-07-21",1,4,"amazon",
"Linkedin","2024-02-24","pune");
INSERT INTO learners(learner_name,learner_lastname,learner_phonrNO,learner_email,learnerEnrollmentDate,selectCourse,yearofexperience,
learnerCompany,sourceOfJoining,batch_start_Date,lacation) VALUES("ak","kushwaha","666857494","anju9131@gmail.com","2024-08-21",2,5,"google",
"indeed","2024-06-14","bangluru");
INSERT INTO learners(learner_name,learner_lastname,learner_phonrNO,learner_email,learnerEnrollmentDate,selectCourse,yearofexperience,
learnerCompany,sourceOfJoining,batch_start_Date,lacation) VALUES("at","tamrakar","49303048303","at3442@gmail.com","2024-09-1",3,6,"microsoft",
"naukri","2024-03-21","delhi");
INSERT INTO learners(learner_name,learner_lastname,learner_phonrNO,learner_email,learnerEnrollmentDate,selectCourse,yearofexperience,
learnerCompany,sourceOfJoining,batch_start_Date,lacation) VALUES("kk","kushwaha","49303048303","kk3442@gmail.com","2024-01-1",3,6,"",
"unstop","2024-04-23","delhi");
INSERT INTO learners(learner_name,learner_lastname,learner_phonrNO,learner_email,learnerEnrollmentDate,selectCourse,yearofexperience,
learnerCompany,sourceOfJoining,batch_start_Date,lacation) VALUES("np","patel","49303048303","np4567@gmail.com","2024-01-4",3,6,"",
"job","2024-05-22","delhi");

UPDATE learners SET  learner_name="trapti patel"  WHERE learner_id=1
--data analysis [Employee, Course,Learner]
--1. give me the record of the employee getting highest salary
SELECT * FROM learners
ORDER BY learner_id DESC
LIMIT 1
/*
same as the above command
SELECT * FROM employee WHERE salary=(
SELECT MAX(salary)
FROM employee
);
*/
--2. give me the record of the employee getting highest salary and age is bigger than 25
/*
SELECT MAX(salary) as max_salry FROM employee
SELECT MMIN(salary)as max_salry  FROM employee
*/
SELECT age FROM employee WHERE age>25 ORDER BY salary DESC LIMIT 1

--3.Display the number of enrollments for the courseid =3 [SQL BOOTcamp]
   SELECT COUNT(*) AS num_of_enrollment FROM learners WHERE selectCourse=3
   
--4. display the number of all enrollments
SELECT COUNT(*) AS tolal_enrollment FROM learners

--5. count the number of learners enrolled in january maonth

SELECT COUNT(*) AS num_of_ln FROM learners WHERE learnerEnrollmentDate LIKE '%-01-%' 

--6.update the anajli m data with year of experience as 1 and learner company is amazon

UPDATE learners SET yearofexperience=2 , learnerCompany="google" WHERE learner_id=1

SELECT * FROM learners

--7. count numberof company where learner doing their job
--count -> count the non null entries
--unique count of company
--given below command not find unique comapny name
SELECT COUNT(learnerCompany)FROM learners
--it count only unique company name
SELECT COUNT(DISTINCT learnerCompany)AS unique_company_count FROM learners

---which course have the highest enrollment rate




