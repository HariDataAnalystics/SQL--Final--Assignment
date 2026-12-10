create database Analyzing;
use Analyzing;

create table learners(
learner_id int primary key,
full_name varchar(100),
country varchar(100)
);

create table courses(
course_id int primary key,
course_name varchar(100),
category varchar(100),
unit_price decimal(10,2)
);

create table purchases(
purchase_id int primary key,
learner_id int,
course_id int,
quantity int,
purchase_date date,
Foreign Key (learner_id) references learners(learner_id),
Foreign Key (course_id) references  courses(course_id)
);

insert into courses values
(1,'Python Programming','Programming',2500),
(2,'Data Analytics','Analytics',3000),
(3,'Microsoft Excel','Office Tools',1500),
(4,'Power BI','Business Intelligence',2000),
(5,'SQL Database','Database',1800);

select* from courses;

insert into learners values
(100,'Arun Kumar','India'),
(101,'Hari Haran','USA'),
(102,'Dvid Lee','Singapore'),
(103,'Michel Brown','UK'),
(104,'Akira Tanaka','Japan');

select* from learners;

insert into purchases values
(1001,100,1,5,'2026-01-10'),
(1002,101,2,2,'2026-01-12'),
(1003,102,3,3,'2026-01-18'),
(1004,103,4,1,'2026-01-26'),
(1005,104,5,2,'2026-01-30'),
(1006,null,null,3,'2026-02-02');

select* from purchases;
use Analyzing;
-- Data Exploration Using Joins
-- INNER JOIN
select 
l.full_name as Learner_name,c.course_name as course_Name,c.category as Category,p.quantity as Quality,
concat('$',format(p.quantity*c.unit_price,2)) as Total_Amount,p.purchase_date as Purchase_Date from learners l inner join purchases p on 
l.learner_id=p.purchase_id inner join courses c on p.course_id=c.course_id order by (p.quantity*c.unit_price)desc;

-- LEFT JOIN
select 
l.full_name as Learner_name,c.course_name as course_Name,c.category as Category,p.quantity as Quality,
concat('$',format(p.quantity*c.unit_price,2)) as Total_Amount,p.purchase_date as Purchase_Date from learners l left join purchases p on 
l.learner_id=p.purchase_id left join courses c on p.course_id=c.course_id order by (p.quantity*c.unit_price)desc;

-- RIGHT JOIN

select 
l.full_name as Learner_name,c.course_name as course_Name,c.category as Category,p.quantity as Quality,
concat('$',format(p.quantity*c.unit_price,2)) as Total_Amount,p.purchase_date as Purchase_Date from learners l right join purchases p on 
l.learner_id=p.purchase_id right join courses c on p.course_id=c.course_id order by (p.quantity*c.unit_price)desc;

-- Core Analytical Queries

select l.learner_id,l.full_name as Learner_Name,l.country as Country, coalesce(sum(p.quantity* c.unit_price),0) as Total_Spending from learners l
left join purchases p on l.learner_id=p.learner_id left join courses c on p.course_id=c.course_id group by l.learner_id,l.full_name,l.country order by
Total_Spending desc;

 SELECT
    c.course_id,
    c.course_name AS Course_Name,
    SUM(p.quantity) AS Total_Quantity
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY Total_Quantity DESC
LIMIT 3;

SELECT
    c.category AS Category,
    SUM(p.quantity * c.unit_price) AS Total_Revenue,
    COUNT(DISTINCT p.learner_id) AS Unique_Learners
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY Total_Revenue DESC;

SELECT
    l.learner_id,
    l.full_name AS Learner_Name,
    COUNT(DISTINCT c.category) AS Total_Categories
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1;

SELECT
    c.course_id,
    c.course_name AS Course_Name,
    c.category AS Category,
    c.unit_price AS Unit_Price
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;

-- Subqueries & Correlated Subqueries

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        COALESCE(SUM(p.quantity * c.unit_price), 0) AS Total_Spending
    FROM learners l
    LEFT JOIN purchases p
        ON l.learner_id = p.learner_id
    LEFT JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT *
FROM learner_spending
WHERE Total_Spending > (
    SELECT AVG(Total_Spending)
    FROM learner_spending
);

SELECT
    course_id,
    course_name,
    category,
    unit_price
FROM courses
WHERE unit_price > ANY (
    SELECT unit_price
    FROM courses
    WHERE category = 'Beginner'
);

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        l.country,
        COALESCE(SUM(p.quantity * c.unit_price), 0) AS Total_Spending
    FROM learners l
    LEFT JOIN purchases p
        ON l.learner_id = p.learner_id
    LEFT JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name, l.country
)
SELECT *
FROM learner_spending ls
WHERE Total_Spending > (
    SELECT AVG(ls2.Total_Spending)
    FROM learner_spending ls2
    WHERE ls2.country = ls.country
);

-- CTE, CASE, View, and NULL Handling

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        l.country,
        SUM(p.quantity * c.unit_price) AS total_spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY
        l.learner_id,
        l.full_name,
        l.country)
SELECT *
FROM learner_spending
WHERE total_spending > 10000
ORDER BY total_spending DESC;

SELECT
    c.course_id,
    c.course_name AS Course_Name,
    c.category AS Category,
    c.unit_price AS Unit_Price,
    IFNULL(SUM(p.quantity), 0) AS Total_Purchases
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price
ORDER BY Total_Purchases DESC;

CREATE OR REPLACE VIEW category_performance_view AS
SELECT
    c.category AS Category,
    SUM(p.quantity * c.unit_price) AS Total_Revenue,
    COUNT(p.purchase_id) AS Number_of_Purchases,
    AVG(p.quantity * c.unit_price) AS Average_Revenue_Per_Purchase
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category;

SELECT * FROM category_performance_view;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';