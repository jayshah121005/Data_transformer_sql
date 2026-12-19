# Data Transformer – SQL Project

## Project Overview
Data Transformer is a SQL project designed to practice and understand different SQL operations using MySQL.

This project uses three tables: Customers, Orders, and Employees. It covers SQL joins, subqueries, date functions, string functions, window functions, and conditional statements.

## Database Name
`Data_Transformer`

## Tables

### 1. Customers
Stores customer information.

- CustomerID
- FirstName
- LastName
- Email
- RegistrationDate

### 2. Orders
Stores customer order details.

- OrderID
- CustomerID
- OrderDate
- TotalAmount

### 3. Employees
Stores employee information.

- EmployeeID
- FirstName
- LastName
- Department
- HireDate
- Salary

## SQL Concepts Used

### 1. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN (using LEFT JOIN, RIGHT JOIN and UNION)

### 2. Subqueries
- Finding customers with orders above the average order amount.
- Finding employees with salaries above the average salary.

### 3. Date Functions
- YEAR()
- MONTH()
- DATEDIFF()
- DATE_FORMAT()

### 4. String Functions
- CONCAT()
- REPLACE()
- UPPER()
- LOWER()
- TRIM()

### 5. Window Functions
- SUM() OVER() for calculating running totals.
- RANK() OVER() for ranking orders based on total amount.

### 6. Conditional Statements
- CASE WHEN for assigning discounts.
- CASE WHEN for categorizing employee salaries.

## Tools Used
- MySQL
- MySQL Workbench

## Assumptions
- MySQL does not directly support FULL OUTER JOIN, so UNION is used with LEFT JOIN and RIGHT JOIN.
- High salary is considered ₹55,000 or above.
- Medium salary is considered between ₹50,000 and ₹54,999.
- Low salary is considered below ₹50,000.
- Orders above ₹1,000 receive a 10% discount.
- Orders of ₹500 or above receive a 5% discount.
- Orders below ₹500 receive no discount.
- Running total is calculated across all orders, not separately for each customer.

## Learning Outcomes
Through this project, I practiced:

- Creating databases and tables.
- Inserting and retrieving data.
- Joining multiple tables.
- Working with subqueries.
- Using date and string functions.
- Applying window functions.
- Using CASE statements for conditional logic.

## Conclusion
This project helped me improve my SQL knowledge and understand how SQL can be used to retrieve, transform, and analyze data.

---

**Project:** Data Transformer  
**Language:** SQL  
**Database:** MySQL
