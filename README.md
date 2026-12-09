# Student Management & Goal Tracker

A small collection of three projects built to demonstrate hands-on skills in **Java**, **SQL**, and **HTML5 / CSS3 / JavaScript**.

**Author:** Dhruv Kumar
B.Tech CSE, Parul University, Vadodara

---

## Projects

| # | Project | File | Technology |
|---|---------|------|------------|
| 1 | Student Management System (console app) | `StudentManagement.java` | Java |
| 2 | Student Management Database | `StudentManagement.sql` | SQL |
| 3 | Goal Tracker (web app) | `index.html` | HTML5, CSS3, JavaScript |

---

## 1. Java: Student Management System

A console application to manage student records.

**Features**
- Add, list, update CGPA, and delete students
- Top 3 students by CGPA (Java Streams)
- Average CGPA per course (grouping with Collectors)
- Input validation and exception handling

**Concepts used:** OOP (classes, encapsulation), collections (`LinkedHashMap`, `List`), streams, lambda expressions, exception handling.

**Run**
```bash
javac StudentManagement.java
java StudentManagement
```
Requires JDK 8 or later.

---

## 2. SQL: Student Management Database

Schema, sample data and queries for a student/course/enrollment system.

**Includes**
- Tables with primary keys, foreign keys and CHECK constraints
- Sample data for departments, students, courses and enrollments
- Queries: JOINs, GROUP BY / HAVING, subqueries, window function (`RANK() OVER`), a reusable VIEW
- UPDATE and DELETE examples

**Run**
Open `StudentManagement.sql` in MySQL Workbench, DB Browser for SQLite, or any online SQL tool and execute the whole script.
Tested in SQLite. MySQL and PostgreSQL may need minor syntax changes.

---

## 3. HTML5 / CSS3 / JavaScript: Goal Tracker

A responsive single-page app to track personal goals.

**Features**
- Add goals with a category
- Mark goals complete and delete them
- Filter by All / Active / Done
- Progress bar showing completion percentage
- Data saved in the browser using `localStorage`

**Concepts used:** semantic HTML5, CSS variables, flexbox/grid, DOM manipulation, event handling, `localStorage`, safe text rendering.

**Run**
Open `index.html` in any browser. No installation needed.

**Live demo:** add your GitHub Pages link here after deploying (Settings → Pages → deploy from `main` branch).

---

## Repository Structure

```
.
├── StudentManagement.java
├── StudentManagement.sql
├── index.html
└── README.md
```
