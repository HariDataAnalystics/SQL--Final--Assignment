# 📊 E-Learning Purchase Data Analysis Using MySQL

## 📌 Project Overview

This project focuses on analyzing an online learning platform's purchase data using **MySQL**.

The platform offers various digital courses to learners across different countries. The objective of this project is to analyze learner purchasing behavior, course performance, category-wise revenue, and overall sales trends using SQL queries.

This project demonstrates my practical knowledge of relational database management, SQL joins, subqueries, Common Table Expressions (CTEs), aggregate functions, CASE expressions, and views.

## 🎯 Project Objectives

- Analyze total revenue and sales trends.
- Understand learner purchasing behavior.
- Identify the most purchased courses.
- Analyze category-wise revenue performance.
- Identify learners with higher spending.
- Find courses that have never been purchased.
- Generate meaningful business insights using SQL.

## 🗂️ Database Information

**Database Name:** `Analyzing`

This project uses three relational tables:

### 1. Learners Table

Stores learner information.

| Column | Description |
|---|---|
| learner_id | Primary Key |
| full_name | Learner Name |
| country | Country of Residence |

### 2. Courses Table

Stores information about available courses.

| Column | Description |
|---|---|
| course_id | Primary Key |
| course_name | Course Title |
| category | Course Category |
| unit_price | Price per Course |

### 3. Purchases Table

Stores learner purchase transactions.

| Column | Description |
|---|---|
| purchase_id | Primary Key |
| learner_id | Foreign Key |
| course_id | Foreign Key |
| quantity | Number of Courses Purchased |
| purchase_date | Date of Purchase |

## 🔗 Database Relationships

- One learner can make multiple purchases.
- One course can appear in multiple purchase records.
- The purchases table connects learners and courses using foreign keys.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Language:** SQL
- **Platform:** MySQL Workbench
- **Version Control:** Git & GitHub

## 📚 SQL Concepts Used

### 1. Database Setup & Data Entry
- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- INSERT INTO

### 2. Data Exploration Using Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Column Aliases
- ORDER BY
- Currency Formatting

### 3. Core Analytical Queries
- GROUP BY
- HAVING
- COUNT()
- SUM()
- AVG()
- DISTINCT
- LIMIT

### 4. Subqueries & Correlated Subqueries
- Nested Subqueries
- ANY Operator
- Correlated Subqueries
- Average Spending Analysis

### 5. Advanced SQL Concepts
- Common Table Expressions (CTEs)
- CASE Expressions
- IFNULL()
- COALESCE()
- CREATE VIEW

## 📈 Business Questions & Analysis

The project addresses the following 12 analytical questions:

| Question | Analysis |
|---|---|
| Q1 | Calculate each learner's total spending with their country. |
| Q2 | Identify the top 3 most purchased courses by quantity. |
| Q3 | Calculate category-wise total revenue and unique learners. |
| Q4 | Identify learners purchasing from multiple categories. |
| Q5 | Find courses that have never been purchased. |
| Q6 | Find learners whose spending is above average learner spending. |
| Q7 | Identify courses priced higher than any course in the Beginner category. |
| Q8 | Find learners spending more than their country's average spending. |
| Q9 | Use a CTE to identify learners spending above 10,000. |
| Q10 | Classify learners as High Value, Medium Value, or Low Value. |
| Q11 | Display all courses and replace NULL purchase counts with zero. |
| Q12 | Create a category performance view showing revenue and purchase statistics. |

## 💡 Key Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational databases.
- Establishing primary and foreign key relationships.
- Writing SQL queries to retrieve and analyze data.
- Combining multiple tables using different JOIN operations.
- Performing business analysis using aggregate functions.
- Applying subqueries and CTEs to solve analytical problems.
- Handling NULL values in SQL.
- Creating views for simplified reporting.
- Converting raw transaction data into meaningful business insights.

## 📁 Project Structure

```text
MYSQL-E-Learning-Purchase-Analysis/
│
├── MYSQL Final Assignment.sql
│
└── README.md
```

## ▶️ How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Open the `MYSQL Final Assignment.sql` file.
4. Execute the SQL script.
5. Explore the database tables and analytical queries.
6. Execute individual queries to view the results.

## 👨‍💻 About Me

I am an **Aspiring Data Analyst** with a background in Biomedical Engineering and a strong interest in data analytics.

Currently, I am developing my technical skills in:

- Excel
- SQL
- Python
- Power BI

I enjoy working with data, solving analytical problems, and transforming raw data into meaningful insights.

**This project is part of my Data Analytics learning journey and GitHub portfolio.**

---

⭐ If you find this project useful, feel free to explore the repository!
