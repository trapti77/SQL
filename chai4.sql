SHOW DATABASES
USE learner
SHOW TABLES

--COUNT OF number of student who joins the course via linkedin,naukri and community
 SELECT sourceOfJoining ,COUNT(*) AS num_of_students
 FROM learners
 GROUP BY  sourceOfJoining
 
 --Grouping via sourceOfJoining and th location (two column)
 SELECT sourceOfJoining,learnerCompany,COUNT(*) AS num_of_students
 FROM learners
 GROUP BY  sourceOfJoining,learnerCompany
 
 --corresponding to each course ,how many students have enrolled
 SELECT selectCourse ,COUNT(*) as num_of_student 
 FROM learners
 GROUP BY selectCourse
 -------------------------------------------------------------------
  UPDATE learners SET  sourceOfJoining="Linkedin" where learner_id=3
----------------------------------------------------------------------
 --corresponding to individual  source of joining ,give the maximum years of experience any person
 
 SELECT sourceOfJoining ,MAX(yearofexperience) AS exp_of_std
 FROM learners
 GROUP BY sourceOfJoining 
 
 --corresponding to individual  source of joining ,give the minimum  years of experience any person
 SELECT sourceOfJoining ,MIN(yearofexperience) AS exp_of_std
 FROM learners
 GROUP BY sourceOfJoining 
 
 --corresponding to individual  source of joining ,give the AVERAGE years of experience any person
 SELECT sourceOfJoining ,AVG(yearofexperience) AS exp_of_std
 FROM learners
 GROUP BY sourceOfJoining 
 
 --corresponding to individual  source of joining ,give the SUM OF ALL years of experience any person
 SELECT sourceOfJoining ,SUM(yearofexperience) AS exp_of_std
 FROM learners
 GROUP BY sourceOfJoining 
 
 --Display the records of those learner who join the course via more than 1 sourseof joining
 SELECT sourceOfJoining,COUNT(*) AS num_of_coursejoin
 FROM learners
 GROUP BY sourceOfJoining
 HAVING num_of_coursejoin
  --Filteration is required on aggregation
 -- after group by apply having clause
 SELECT sourceOfJoining,COUNT(*) AS num_of_coursejoin
 FROM learners
 GROUP BY sourceOfJoining
 HAVING num_of_coursejoin>1
 --display the count of those students who joined via linkedin
 SELECT sourceOfJoining,COUNT(*) AS num_of_coursejoin
 FROM learners
 GROUP BY sourceOfJoining
 HAVING sourceOfJoining="Linkedin"
 
 --display the course which  does not include excel
 SELECT * FROM Course
 WHERE course_name NOT LIKE "%excel%"
 
 --display the record of those student who have less than  4 yearof experience  and sourceof joining is equal to lonkedin and location pune
 SELECT * FROM learners 
 WHERE yearofexperience>4 AND sourceOfJoining="indeed" AND lacation="bangluru" 
 
 --display the records of students who have year of experience btw 1 to 6
  SELECT * FROM learners 
 WHERE  yearofexperience BETWEEN 1 AND 5

 --display the records of those std who have less than 6 yearof experience or  source of joining eqal to unstop
  SELECT * FROM learners 
 WHERE yearofexperience=6 OR sourceOfJoining="unstop"
 
 ----------------------------------------------ALTER COMMAND------------------------
 -----------------ADD COLUMN
 ALTER TABLE learners ADD COLUMN age INT NOT NULL DEFAULT 19
 -------------------MODIFY TABLE
 ALTER TABLE learners MODIFY COLUMN learner_name VARCHAR(40)
 
 ---------------------DROP COLUMN
 ALTER TABLE learners DROP COLUMN learner_name)
ALTER TABLE learners DROP PRIMARY KEY
  
  ----------------------RENAME TABLE NAME
   ALTER TABLE learners RENAME TO new_table_name
   
-------------------CHANGE COLUMN (rename)
 ALTER TABLE learners 
 CHANGE COLUMN age learner_age INT
 
 -------------------TRUNCATE TABLE
 ALTER TABLE learners 
TRUNCATE TABLE tble_name

----------DATA TYPE IN SQL-------------DECIMAL 

CREATE TABLE Course_up(
    courseID INT AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    course_duration DECIMAL(3,1) NOT NULL,
    course_fee INT NOT NULL,
    changed_at TIMESTAMP DEFAULT NOW() ON UPDATE NOW(),
    PRIMARY KEY(courseID)
)
DROP TABLE Course_up
INSERT INTO Course_up(course_name,course_duration,course_fee) VALUES("excel mastery course",5.3,20000);
INSERT INTO Course_up(course_name,course_duration,course_fee) VALUES("dsa interview prep",10.1,80000);
INSERT INTO Course_up(course_name,course_duration,course_fee) VALUES("SQL bootcapm",1.5,10000);
INSERT INTO Course_up(course_name,course_duration,course_fee) VALUES("machine learning",4.3,50000);

SELECT * FROM Course_up
--------Update the coursefee of sql bootcamp to 3999
UPDATE Course_up SET course_fee=3999 WHERE courseID=3

SHOW TABLES



 
 