<div align="center">

# 🔄 Data Transformer

### Turn raw tables into useful answers with SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-17%2F17-2ea44f?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)

**Joins** · **Subqueries** · **Date & String Functions** · **Window Functions** · **CASE**

</div>

---

## 📑 Table of Contents

1. [About the project](#-about-the-project)
2. [Project flow](#-project-flow)
3. [Database design](#-database-design)
4. [Sample data](#-sample-data)
5. [How to run](#-how-to-run)
6. [Queries and results](#-queries-and-results)
7. [Quick syntax cheat sheet](#-quick-syntax-cheat-sheet)
8. [Task checklist](#-task-checklist)
9. [What I learned](#-what-i-learned)

---

## 💡 About the project

**Data Transformer** is a hands-on SQL project that acts like a small **Corporate Data Analysis System**. It has three modules, and 17 queries that show how raw data can be joined, filtered, cleaned, ranked and grouped into something a manager can actually read.

| 🧩 Module | 🗄️ Table | 📌 What it holds |
|-----------|----------|------------------|
| 👥 Customer Information | `Customers` | who the customers are |
| 🛒 Sales Transactions | `Orders` | what was ordered, when, and for how much |
| 🧑‍💼 Employee Performance | `Employees` | staff, department and salary |

### 📦 Files

```
📁 Data-Transformer
 ├── 📄 DataTransformer.sql    → tables, sample data and all 17 queries
 └── 📄 README.md              → project guide (this file)
```

> ✅ Tested on MariaDB 10.11 and written for **MySQL 8.0+** (window functions need 8.0 or above).

---

## 🧭 Project flow

```mermaid
flowchart LR
    A([🗃️ Create database]) --> B([📋 Create 3 tables])
    B --> C([✍️ Insert sample data])
    C --> D([🔎 Run 17 queries])
    D --> E([📊 Get reports])

    style A fill:#4479A1,color:#fff,stroke:none
    style B fill:#4479A1,color:#fff,stroke:none
    style C fill:#4479A1,color:#fff,stroke:none
    style D fill:#F29111,color:#fff,stroke:none
    style E fill:#2ea44f,color:#fff,stroke:none
```

The queries are grouped into six parts:

| Part | Topic | Queries |
|:----:|-------|:-------:|
| 1 | 🔗 Joins | 1 – 4 |
| 2 | 🪆 Subqueries | 5 – 6 |
| 3 | 📅 Date functions | 7 – 9 |
| 4 | 🔤 String functions | 10 – 13 |
| 5 | 🪟 Window functions | 14 – 15 |
| 6 | 🔀 CASE expression | 16 – 17 |

---

## 🗺️ Database design

### Relationship between tables

```mermaid
erDiagram
    Customers ||--o{ Orders : "places"
    Customers {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        date RegistrationDate
        varchar Email
    }
    Orders {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    Employees {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }
```

> One customer can place **many** orders (one-to-many). `Employees` stands alone.

<details>
<summary><b>📋 Click to see full table structure</b></summary>

<br>

**👥 Customers**

| Column | Type | Note |
|--------|------|------|
| `CustomerID` | INT | 🔑 Primary key |
| `FirstName` | VARCHAR(50) | |
| `LastName` | VARCHAR(50) | |
| `RegistrationDate` | DATE | |
| `Email` | VARCHAR(100) | |

**🛒 Orders**

| Column | Type | Note |
|--------|------|------|
| `OrderID` | INT | 🔑 Primary key |
| `CustomerID` | INT | 🔗 Foreign key → `Customers(CustomerID)` |
| `OrderDate` | DATE | |
| `TotalAmount` | DECIMAL(10,2) | |

**🧑‍💼 Employees**

| Column | Type | Note |
|--------|------|------|
| `EmployeeID` | INT | 🔑 Primary key |
| `FirstName` | VARCHAR(50) | |
| `LastName` | VARCHAR(50) | |
| `Department` | VARCHAR(50) | |
| `HireDate` | DATE | |
| `Salary` | DECIMAL(10,2) | |

</details>

---

## 🧪 Sample data

<details open>
<summary><b>👥 Customers (5 rows)</b></summary>

<br>

| CustomerID | FirstName | LastName | RegistrationDate | Email |
|:----------:|-----------|----------|:----------------:|-------|
| 1 | John | Doe | 2022-03-15 | john.doe@email.com |
| 2 | Jane | Smith | 2022-04-20 | jane.smith@email.com |
| 3 | Michael | Brown | 2022-06-10 | michael.brown@email.com |
| 4 | Emily | Davis | 2023-01-05 | emily.davis@email.com |
| 5 | Robert | Wilson | 2023-05-12 | `  robert.wilson@email.com  ` |

</details>

<details open>
<summary><b>🛒 Orders (7 rows)</b></summary>

<br>

| OrderID | CustomerID | OrderDate | TotalAmount |
|:-------:|:----------:|:---------:|------------:|
| 101 | 1 | 2023-07-01 | 150.50 |
| 102 | 2 | 2023-07-03 | 200.75 |
| 103 | 1 | 2023-07-05 | 1200.00 |
| 104 | 3 | 2023-07-07 | 650.00 |
| 105 | 4 | 2023-07-10 | 450.00 |
| 106 | 2 | 2023-07-12 | 1100.00 |
| 107 | 3 | 2023-07-15 | 300.00 |

</details>

<details open>
<summary><b>🧑‍💼 Employees (5 rows)</b></summary>

<br>

| EmployeeID | FirstName | LastName | Department | HireDate | Salary |
|:----------:|-----------|----------|------------|:--------:|-------:|
| 1 | Mark | Johnson | Sales | 2020-01-10 | 50,000 |
| 2 | Susan | Lee | HR | 2021-03-20 | 55,000 |
| 3 | David | Miller | IT | 2019-06-15 | 65,000 |
| 4 | Sarah | Taylor | Finance | 2022-02-01 | 42,000 |
| 5 | James | Anderson | IT | 2018-09-12 | 80,000 |

</details>

> 💬 **Why these two details?** Robert (customer 5) has **no orders**, and his email has **extra spaces**. That makes the LEFT JOIN, FULL OUTER JOIN and TRIM queries show something real.

---

## ▶️ How to run

1. Open **MySQL Workbench** or the `mysql` command line.
2. Open `DataTransformer.sql`.
3. Run the whole file.

```bash
mysql -u root -p < DataTransformer.sql
```

The script drops and re-creates the `DataTransformer` database each time, so you can run it as many times as you like. 🔁

---

## 🔎 Queries and results

### 🔗 Part 1: Joins

```mermaid
flowchart TB
    C[(👥 Customers)] --- J{{JOIN on CustomerID}} --- O[(🛒 Orders)]
    J --> I[INNER JOIN<br/>only matching rows]
    J --> L[LEFT JOIN<br/>all customers]
    J --> R[RIGHT JOIN<br/>all orders]
    J --> F[FULL OUTER JOIN<br/>everything]
```

| # | Task | Technique | Rows |
|:-:|------|-----------|:----:|
| 1 | Orders with customer details | `INNER JOIN` | 7 |
| 2 | All customers and their orders (if any) | `LEFT JOIN` | 8 |
| 3 | All orders and their customers | `RIGHT JOIN` | 7 |
| 4 | All customers and all orders | `LEFT JOIN` + `UNION` + `RIGHT JOIN` | 8 |

> ℹ️ MySQL has no `FULL OUTER JOIN` keyword, so query 4 joins a LEFT and a RIGHT result with `UNION`.

<details>
<summary><b>👀 See output of Query 2 (LEFT JOIN)</b></summary>

<br>

| CustomerID | FirstName | LastName | OrderID | TotalAmount |
|:----------:|-----------|----------|:-------:|------------:|
| 1 | John | Doe | 101 | 150.50 |
| 1 | John | Doe | 103 | 1200.00 |
| 2 | Jane | Smith | 102 | 200.75 |
| 2 | Jane | Smith | 106 | 1100.00 |
| 3 | Michael | Brown | 104 | 650.00 |
| 3 | Michael | Brown | 107 | 300.00 |
| 4 | Emily | Davis | 105 | 450.00 |
| 5 | Robert | Wilson | `NULL` | `NULL` |

</details>

### 🪆 Part 2: Subqueries

| # | Task | Logic | Result |
|:-:|------|-------|--------|
| 5 | Customers with an order above the average amount | average order = **578.75**, so orders 103, 104 and 106 qualify | John, Jane, Michael |
| 6 | Employees earning above the average salary | average salary = **58,400** | David (65,000), James (80,000) |

### 📅 Part 3: Date functions

| # | Task | Function | Example |
|:-:|------|----------|---------|
| 7 | Year and month | `YEAR()`, `MONTH()` | `2023` and `7` |
| 8 | Days since the order | `DATEDIFF(CURDATE(), OrderDate)` | order 101 → `1266` days (on 18-Dec-2026) |
| 9 | Readable date | `DATE_FORMAT(OrderDate, '%d-%b-%Y')` | `2023-07-01` → `01-Jul-2023` |

> ⏰ Query 8 changes every day because it uses today's date.

### 🔤 Part 4: String functions

| # | Task | Function | Before → After |
|:-:|------|----------|----------------|
| 10 | Full name | `CONCAT()` | `John` + `Doe` → `John Doe` |
| 11 | Replace text | `REPLACE()` | `John` → `Jonathan` |
| 12 | Upper and lower case | `UPPER()`, `LOWER()` | `John Doe` → `JOHN` and `doe` |
| 13 | Remove extra spaces | `TRIM()` | `[  robert.wilson@email.com  ]` → `[robert.wilson@email.com]` |

### 🪟 Part 5: Window functions

| # | Task | Function |
|:-:|------|----------|
| 14 | Running total of order amounts | `SUM() OVER (ORDER BY OrderDate, OrderID)` |
| 15 | Rank orders by amount | `RANK() OVER (ORDER BY TotalAmount DESC)` |

<details>
<summary><b>👀 See output of Query 14 (running total)</b></summary>

<br>

| OrderID | OrderDate | TotalAmount | RunningTotal |
|:-------:|:---------:|------------:|-------------:|
| 101 | 2023-07-01 | 150.50 | 150.50 |
| 102 | 2023-07-03 | 200.75 | 351.25 |
| 103 | 2023-07-05 | 1200.00 | 1551.25 |
| 104 | 2023-07-07 | 650.00 | 2201.25 |
| 105 | 2023-07-10 | 450.00 | 2651.25 |
| 106 | 2023-07-12 | 1100.00 | 3751.25 |
| 107 | 2023-07-15 | 300.00 | 4051.25 |

</details>

<details>
<summary><b>👀 See output of Query 15 (rank)</b></summary>

<br>

| OrderID | TotalAmount | OrderRank |
|:-------:|------------:|:---------:|
| 103 | 1200.00 | 🥇 1 |
| 106 | 1100.00 | 🥈 2 |
| 104 | 650.00 | 🥉 3 |
| 105 | 450.00 | 4 |
| 107 | 300.00 | 5 |
| 102 | 200.75 | 6 |
| 101 | 150.50 | 7 |

</details>

### 🔀 Part 6: CASE expression

**Query 16: discount rules**

```mermaid
flowchart TD
    A([💰 TotalAmount]) --> B{More than 1000?}
    B -- Yes --> C[🎉 10% off]
    B -- No --> D{More than 500?}
    D -- Yes --> E[👍 5% off]
    D -- No --> F[No discount]
```

| OrderID | TotalAmount | Discount % | FinalAmount |
|:-------:|------------:|:----------:|------------:|
| 101 | 150.50 | 0 | 150.50 |
| 102 | 200.75 | 0 | 200.75 |
| 103 | 1200.00 | 🟢 10 | 1080.00 |
| 104 | 650.00 | 🟡 5 | 617.50 |
| 105 | 450.00 | 0 | 450.00 |
| 106 | 1100.00 | 🟢 10 | 990.00 |
| 107 | 300.00 | 0 | 300.00 |

**Query 17: salary category**

| Salary range | Category |
|--------------|:--------:|
| 60,000 and above | 🟢 High |
| 45,000 to 59,999 | 🟡 Medium |
| below 45,000 | 🔴 Low |

| Employee | Department | Salary | Category |
|----------|------------|-------:|:--------:|
| Mark Johnson | Sales | 50,000 | 🟡 Medium |
| Susan Lee | HR | 55,000 | 🟡 Medium |
| David Miller | IT | 65,000 | 🟢 High |
| Sarah Taylor | Finance | 42,000 | 🔴 Low |
| James Anderson | IT | 80,000 | 🟢 High |

---

## 📝 Quick syntax cheat sheet

```sql
-- JOIN
SELECT c.FirstName, o.OrderID
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Subquery
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Window function
SELECT OrderID, SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

-- CASE
SELECT Salary,
       CASE WHEN Salary >= 60000 THEN 'High'
            WHEN Salary >= 45000 THEN 'Medium'
            ELSE 'Low' END AS SalaryCategory
FROM Employees;
```

---

## ✅ Task checklist

| # | Task | Done |
|:-:|------|:----:|
| 1 | INNER JOIN | ✅ |
| 2 | LEFT JOIN | ✅ |
| 3 | RIGHT JOIN | ✅ |
| 4 | FULL OUTER JOIN | ✅ |
| 5 | Subquery: customers above average order amount | ✅ |
| 6 | Subquery: employees above average salary | ✅ |
| 7 | Year and month from OrderDate | ✅ |
| 8 | Difference in days from today | ✅ |
| 9 | Format date as DD-MMM-YYYY | ✅ |
| 10 | Concatenate first and last name | ✅ |
| 11 | Replace part of a string | ✅ |
| 12 | Upper and lower case | ✅ |
| 13 | Trim email | ✅ |
| 14 | Running total | ✅ |
| 15 | RANK() | ✅ |
| 16 | Discount with CASE | ✅ |
| 17 | Salary category with CASE | ✅ |

---

## 🎓 What I learned

- 🔗 A **LEFT JOIN** keeps unmatched rows from the left table, an **INNER JOIN** drops them.
- 🪆 A **subquery** can sit inside another one to compare a value with an average.
- 🪟 **Window functions** give running totals and ranks without squashing rows like `GROUP BY`.
- 🔀 **CASE** works like if / else inside a query.
- 🧩 MySQL needs a **UNION trick** to do a FULL OUTER JOIN.

---

<div align="center">

Made with ❤️ and SQL by **Laksh**

⭐ If this helped you, give the repo a star!

</div>
