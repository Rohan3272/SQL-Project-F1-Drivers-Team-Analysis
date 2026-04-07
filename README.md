# SQL-Project-F1-Drivers-Team-Analysis
SQL project analyzing Formula 1 drivers and team data using joins, aggregations, subqueries, and relational database design.

## Overview
This project involves designing and querying a relational database based on Formula 1 drivers and their team history. It demonstrates core SQL concepts such as joins, aggregations, filtering, subqueries, and analytical querying.

---

## Database Structure

### Database
F1_Drivers

### Tables

#### f1_drivers
Contains driver-level statistics:
- Driver Name
- Nationality
- Championships
- Race Statistics (Wins, Podiums, Points, etc.)
- Performance Metrics (Win Rate, Podium Rate, etc.)
- Active Status and Era Information

#### Driver_Teams
Tracks driver-team relationships across seasons:
- Driver Name (Foreign Key)
- Team Name
- Season

---

## Relationships
- One-to-Many relationship:
  - One driver can be associated with multiple teams across seasons
- Foreign Key:
  - Driver_Teams.Driver_Name references f1_drivers.Driver

---

## SQL Concepts Used
- SELECT, DISTINCT
- INNER JOIN
- GROUP BY and HAVING
- Aggregate Functions (COUNT, SUM)
- Subqueries
- EXISTS and NOT EXISTS
- LIKE operator
- CASE statements
- Self Joins

---

## Analysis Performed

### Basic Queries
- Listing unique teams
- Filtering teams based on patterns
- Retrieving driver data for specific seasons

### Intermediate Queries
- Counting number of seasons per team
- Identifying drivers by team history
- Calculating total career points for specific teams

### Advanced Queries
- Finding teams with fewer than three drivers
- Identifying teammate pairs using self join
- Detecting teams with highest driver count in a season
- Finding drivers who never drove for specific teams
- Categorizing drivers into racing eras using CASE

---

## Sample Insights
- Identification of dominant teams such as Ferrari, Mercedes, and Red Bull
- Distribution of drivers across teams and seasons
- Historical team participation trends
- Era-based classification of drivers

---

## Tools Used
- MySQL / SQL
- Relational Database Design

---

## Project Structure
- schema.sql – Table creation and database setup
- analysis.sql – All analytical queries

---

## Learning Outcomes
- Understanding relational database design
- Writing efficient SQL queries using joins and subqueries
- Performing structured data analysis
- Applying conditional logic in SQL
