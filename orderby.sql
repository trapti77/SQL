CREATE DATABASE orderb;
USE orderb;
CREATE TABLE orderby(
roll INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(40),
marks INT NOT NULL
);
INSERT INTO orderby
(roll,name,city,marks)
VALUES
(101,"tttt","satna",89),
(102,"ssss","rewa",90),
(103,"uuuuu","satna",91),
(104,"wwww","bhopal",76);
SELECT *FROM orderby
ORDER BY city ASC;
SELECT *FROM orderby
ORDER BY city DESC;