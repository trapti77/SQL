USE learner;
CREATE TABLE employee(
emp_id INT AUTO_INCREMENT,
emp_name VARCHAR(50) NOT NULL,
emp_age INT NOT NULL,
emp_salary INT NOT NULL,
emp_location VARCHAR(50) NOT NULL,
PRIMARY KEY(emp_id)
);
DROP TABLE employee;
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("aman",24,20000,"pune");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("akash",21,30000,"delhi");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("abhishek",20,40000,"noida");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("aditya",18,50000,"bangaluru");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("anil",19,60000,"pune");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("anurag",23,70000,"delhi");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("anshu",25,80000,"indore");

SELECT * FROM employee;
---for each location ,what is th count of employee and avg salry of employee in those location
SELECT emp_location,COUNT(emp_location) AS total,AVG(emp_salary) AS avg_salary
FROM employee 
GROUP BY emp_location;

--for each location ,what is th count of employee and avg salry of employee in those location
----aloso display first name and age of the employee
----for this type of problem the JOIN concept come
SELECT emp_name,emp_age,employee.emp_location,total,avg_salary
FROM employee
JOIN
(SELECT emp_location,COUNT(emp_location) AS total,AVG(emp_salary) AS avg_salary
FROM employee 
GROUP BY emp_location) AS temp
ON employee.emp_location=temp.emp_location
--temp is new table that store the value of location total and avg_salary

-----------PARTITION BY-----
--optimize the above quiries via window functions
SELECT emp_name,emp_age,emp_location,
COUNT(emp_location) OVER (PARTITION BY emp_location) AS total,
AVG(emp_salary) OVER(PARTITION BY emp_location) AS avg_salary
FROM employee

SELECT * FROM employee
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("akhi",24,20000,"noida");
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("ansh",21,20000,"delhi");


-------using ----ROW_number 
SELECT emp_name,emp_age,emp_salary,
ROW_NUMBER() OVER (ORDER BY emp_salary DESC)AS emp_rank
FROM employee

-----------using----RANK-

SELECT emp_name,emp_age,emp_salary,
RANK() OVER (ORDER BY emp_salary DESC)AS emp_rank
FROM employee

---------using ----DENSE_rank
SELECT emp_name,emp_age,emp_salary,
DENSE_RANK() OVER (ORDER BY emp_salary DESC)AS emp_rank
FROM employee
INSERT INTO employee(emp_name,emp_age,emp_salary,emp_location) VALUES("ankit",21,70000,"delhi");
--------give the records of employee having second highest salary
SELECT * FROM
(SELECT emp_name,emp_age,emp_salary,emp_location,
DENSE_RANK() OVER (ORDER BY emp_salary DESC)AS emp_rank
FROM employee )AS temp
WHERE emp_rank=2

-----------give the records of employee having second one highest salary
SELECT * FROM
(SELECT emp_name,emp_age,emp_salary,emp_location,
DENSE_RANK() OVER (ORDER BY emp_salary DESC)AS emp_rank
FROM employee )AS temp
WHERE emp_rank=2

------------give the record of heighest salary of employee of each location--
SELECT * FROM 
(SELECT  emp_name,emp_location,emp_salary,
ROW_NUMBER()OVER(PARTITION BY emp_location ORDER BY emp_salary DESC)AS emp_priority
FROM employee)AS temp
WHERE emp_priority=1






