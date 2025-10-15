
USE learner
SHOW TABLES
SELECT * FROM course_up

UPDATE course_up SET course_fee=1499
WHERE courseID=4

------------CASE STATEMENTS IN SQL----------
---------create new column named 'CourseFeesStatus'------
/*
Coursefee>3999-->eexpensive course
corsefee>1499-->moderate course
ELLSE-->cheap course
*/

SELECT courseID,course_name,course_fee,
CASE
    WHEN course_fee>3999 THEN 'Expensive course'
    WHEN course_fee>1499 THEN 'moderate course'
    ELSE 'cheap course'
END AS coursefeestatus
FROM course_up

----------CASE EXPRESSION IN SQL--------
-------it jus like switch statement
--------course type : premium course,plus course,regular course
SELECT courseID,course_name,course_fee,
CASE course_fee
    WHEN 3999 THEN 'premium course'
    WHEN 1499 THEN 'plus course'
    ELSE 'regular course'
END AS courseType
FROM course_up

---create a new table "order"
---OrderID -->PRIMARY KEY(AUTO_INCREMENT)
----order_date-
--order_student_id
---order_status-->complete ,pending,closed
CREATE TABLE orders(
orderID INT NOT NULL AUTO_INCREMENT,
orderDate TIMESTAMP NOT NULL,
order_Learner_Id INT NOT NULL,
order_Status VARCHAR(50) NOT NULL,
PRIMARY KEY(orderID),
FOREIGN KEY(order_Learner_Id) REFERENCES learners(learner_id)
);
SHOW TABLES;
DROP TABLE orders;
SELECT * FROM orders;
/*INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-21',1,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-12',6,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-02-22',3,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-15',4,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-12',5,'COMPLETE');*/
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-16',7,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-13',8,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-14',9,'COMPLETE');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-22',10,'PENDING');
/*INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-12',5,'PENDING');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-25',1,'PENDING');
INSERT INTO orders(orderDate,order_Learner_Id,order_Status) VALUES('2024-01-11',7,'CLOSED');*/

---create tables of column
--1.-----order_learner_id,total_orders
/*
SELECT order_learner_id,COUNT(*) AS total_orders
FROM orders
GROUP BY order_learner_id*/
--2.-----order_learner_id,ladtname,firstname,total_orders
/*
SELECT temp.order_learner_id,temp.total_orders,firstname,lastname
FROM learners
JOIN
(SELECT order_learner_id,COUNT(*) AS total_orders
FROM orders
GROUP BY order_learner_id)AS temp
ON 
learners.learner_id=temp.order_learner_id*/
--3.-----order_learner_id,ladtname,firstname,total_orders,avg_order
--this below code in complex query --so using common table we can optimize this code
/*
//--over is used when more thatn  on aggregation function used so it is requered to display correspnd to every particular value which i write
SELECT temp.order_learner_id,temp.total_orders,firstname,lastname,AVG(SUM(temp.total_orders)) OVER() AS avg_order
FROM
(SELECT order_learner_id,COUNT(*) AS total_orders
FROM orders
GROUP BY order_learner_id)AS temp
JOIN learners
ON 
learners.learner_id=temp.order_learner_id
GROUP BY temp.order_learner_id
*/

---optimized code of above code using common table 




