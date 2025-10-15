CREATE DATABASE chaiaurcode;
SHOW DATABASES;
USE chaiaurcode;
CREATE TABLE chai(
EID INT AUTO_INCREMENT,
name varchar(50) NOT NULL,
lastname varchar(50) NOT NULL,
description varchar(100) NOT NULL
PRIMARY KEY(EID)
);

INSERT INTO chai(EID,name,lastname,description) VALUES (2,"trapti","patel","software engineer");
INSERT INTO chai(EID,name,lastname,description) VALUES (3,"sakshi","patel","Biotechnologist");
INSERT INTO chai(EID,name,lastname,description) VALUES (4,"sonakshi","patel","income tax officer");
INSERT INTO chai(name,lastname,description) VALUES ("sonakshi","patel","income tax officer");
SELECT * FROM chai
--select emp where emp id grater than 3
SELECT * FROM chai WHERE EID>3
SELECT name, lastname FROM chai WHERE EID>3
