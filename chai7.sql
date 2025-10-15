----1.---create database
CREATE DATABASE IF NOT EXISTS ecommerce_sales_data;
SHOW DATABASES;
USE ecommerce_sales_data;
----2.---create the table inside the database
/*CREATE TABLE Sales_Dataset(
order_id VARCHAR(15) NOT NULL,
order_date DATE NOT NULL,
ship_date DATE NOT NULL,
ship_mode VARCHAR(14) NOT NULL,
customer_name VARCHAR(22) NOT NULL,
segment VARCHAR(11) NOT NULL,
state VARCHAR(36) NOT NULL,
country VARCHAR(36) NOT NULL,
market VARCHAR(6) NOT NULL,
region VARCHAR(14) NOT NULL,
product_id VARCHAR(16) NOT NULL,
category VARCHAR(15) NOT NULL,
sub_category VARCHAR(11) NOT NULL,
product_name VARCHAR(127) NOT NULL,
sales DECIMAL(38,0) NOT NULL,
quantity DECIMAL(38,0) NOT NULL,
discount DECIMAL(38,3) NOT NULL,
profit DECIMAL(38,5) NOT NULL,
shipping_cost DECIMAL(38,2) NOT NULL,
order_priority VARCHAR(8) NOT NULL,
years DECIMAL(38,0) NOT NULL
);
SHOW  TABLES;
DESC Sales_Dataset;
*/

DROP TABLE Sales_Dataset;
CREATE TABLE foods (
	`First Name` VARCHAR(11) NOT NULL, 
	`Gender` VARCHAR(6) NOT NULL, 
	`City` VARCHAR(12) NOT NULL, 
	`Frequency` VARCHAR(7) NOT NULL, 
	`Item` VARCHAR(9) NOT NULL, 
	`Spend` DECIMAL(38, 2) NOT NULL
);
---3. load the data avilable in sales_dataset.csv(excel sheet) file to the sales_dataset table
SHOW  TABLES;
SELECT * FROM foods;

/*LOAD DATA INFILE 'C:/Users/user/Documents/sql/foods.csv'
INTO TABLE foods
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;*/
LOAD DATA INFILE 'C:/Users/user/Documents/sql/foods.csv' INTO TABLE foods
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

(First Name, Gender,City,Frequency,Item,Spend);

---1---identify the top 3 states with high spend