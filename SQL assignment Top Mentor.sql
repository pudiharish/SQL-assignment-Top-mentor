use cohort138;

USE cohort138;

CREATE TABLE factory (
    factory_id    INT PRIMARY KEY,
    factory_name  VARCHAR(100),
    location      VARCHAR(50),
    manager_name  VARCHAR(50)
);

INSERT INTO factory VALUES

(1, 'Alpha Manufacturing', 'Pune', 'Rajesh Kumar'),

(2, 'Beta Industries', 'Chennai', 'Suresh Iyer'),

(3, 'Gamma Works', 'Bangalore', 'Anita Sharma'),

(4, 'Delta Corp', 'Hyderabad', 'Ravi Verma'),

(5, 'Omega Manufacturing', 'Ahmedabad', 'Neha Patel');



CREATE TABLE production (
    production_id     INT PRIMARY KEY,
    factory_id        INT,
    product_name      VARCHAR(50),
    quantity_produced INT,
    production_cost   DECIMAL(10,2),
    production_date   DATE,
    shift             VARCHAR(10),
    FOREIGN KEY (factory_id) REFERENCES factory(factory_id)
);

INSERT INTO production VALUES

(1, 1, 'Gear Box', 120, 45000, '2025-01-01', 'Day'),

(2, 1, 'Engine Part', 90, 72000, '2025-01-02', 'Night'),

(3, 2, 'Brake Pad', 200, 30000, '2025-01-03', 'Day'),

(4, 2, 'Clutch Plate', 150, 55000, '2025-01-04', 'Night'),

(5, 3, 'Axle Rod', 80, 40000, '2025-01-05', 'Day'),

(6, 3, 'Gear Box', 110, 46000, '2025-01-06', 'Night'),

(7, 4, 'Piston', 130, 60000, '2025-01-07', 'Day'),

(8, 4, 'Cylinder', 95, 52000, '2025-01-08', 'Night'),

(9, 5, 'Engine Block', 70, 90000, '2025-01-09', 'Day'),

(10, 5, 'Crank Shaft', 60, 85000, '2025-01-10', 'Night'),

(11, 1, 'Brake Pad', 210, 31000, '2025-01-11', 'Day'),

(12, 2, 'Gear Box', 140, 47000, '2025-01-12', 'Night'),

(13, 3, 'Piston', 125, 61000, '2025-01-13', 'Day'),

(14, 4, 'Clutch Plate', 155, 56000, '2025-01-14', 'Night'),

(15, 5, 'Axle Rod', 100, 42000, '2025-01-15', 'Day'),

(16, 1, 'Cylinder', 85, 50000, '2025-01-16', 'Night'),

(17, 2, 'Engine Part', 95, 74000, '2025-01-17', 'Day'),

(18, 3, 'Brake Pad', 220, 33000, '2025-01-18', 'Night'),

(19, 4, 'Gear Box', 115, 48000, '2025-01-19', 'Day'),

(20, 5, 'Piston', 105, 62000, '2025-01-20', 'Night');

1) Display all records from the production table.
Select * from production table;

2) Show only product\_name and quantity\_produced. 
SELECT product_name, quantity_produced
FROM production;

3) Find products where quantity produced is greater than 150.
SELECT *
FROM production
WHERE quantity_produced > 150;

4) Fetch records where production cost is less than 50,000.
SELECT *
FROM production
WHERE production_cost < 50000;

5) Show products with quantity between 80 and 120.
SELECT *
FROM production
WHERE quantity_produced BETWEEN 80 AND 120;

6) Get records where product name is Gear Box.
SELECT *
FROM production
WHERE product_name = 'Gear Box';

7) Display all records from Day shift.
SELECT *
FROM production
WHERE shift = 'Day';

8) Find products manufactured in Night shift. 
SELECT *
FROM production
WHERE shift = 'Night';

9) Display distinct product names. 
SELECT DISTINCT product_name
FROM production;

10) Display distinct shift values.
SELECT DISTINCT shift 
FROM production;

11) Sort records by production cost (ascending)
SELECT * FROM production
ORDER BY production_cost ASC;

12) Sort records by quantity produced (descending).
SELECT * FROM production
ORDER BY production_cost DSC;

13) Sort by production date latest first.
SELECT * FROM production
ORDER BY production_date DESC;

14) Display first 5 records. 
SELECT * FROM production
LIMIT 5;

15)Display top 3 highest production quantities.
SELECT * FROM production
ORDER BY quantity_produced DESC
LIMIT 3;

16) Display 5 records starting from 6th row. 
SELECT * FROM production
LIMIT 5 OFFSET 5;

17) Display production details along with factory name. 
SELECT 
    p.production_id,
    f.factory_name,  -- This comes from the factory table
    p.product_name,
    p.quantity_produced,
    p.production_cost,
    p.production_date,
    p.shift
FROM production p
INNER JOIN factory f ON p.factory_id = f.factory_id;

18) Show factory name and total quantity produced. 

19) List all products manufactured in Pune.
SELECT DISTINCT p.product_name
FROM production p
INNER JOIN factory f ON p.factory_id = f.factory_id
WHERE f.factory_location = 'Pune';

20) Fetch the top 5 most expensive products manufactured in Day shift, along with:

21) Show factory-wise production cost greater than 60,000.


CREATE TABLE factory (
    factory_id    INT PRIMARY KEY,
    factory_name  VARCHAR(100),
    location      VARCHAR(50),
    manager_name  VARCHAR(50)
);

1) Display distinct product names that are manufactured in Bangalore or Pune factories.
SELECT DISTINCT p.product_name
FROM production p
INNER JOIN factory f ON p.factory_id = f.factory_id
WHERE f.factory_location IN ('Bangalore', 'Pune');





