# 🚗 Vehicle Rental System – Database Design & SQL Queries

## 📌 Project Overview

This project demonstrates the design and querying of a Vehicle Rental System database using relational database principles.
The system manages users, vehicles, and bookings, and showcases how real-world business requirements can be implemented using SQL queries.

The project focuses on:
- Proper use of Primary Keys and Foreign Keys
- Writing SQL queries using JOIN, WHERE, EXISTS, GROUP BY, and HAVING
- Applying business logic such as availability, booking history, and aggregation

## 🗂 Database Structure
The database consists of three main tables:
- users – Stores customer and admin information
- vehicles – Stores vehicle details and availability status
- bookings – Stores rental booking information

Relationships:
- One user can make many bookings
- One vehicle can have many bookings over time
- Each booking connects exactly one user and one vehicle


📄 queries.sql – Explanation of SQL Queries

This file contains all required SQL queries that solve real-world business problems.

### 🔹 Query 1: Retrieve Booking Information with Customer and Vehicle Name
#### Purpose:
Fetch booking details along with the customer name and vehicle name.

#### Concepts Used:
- JOIN
- Filtering by user role

#### Explanation:
This query joins the bookings, users, and vehicles tables to display complete booking information.
Only bookings made by users with the role customer are shown.

### 🔹 Query 2: Find Vehicles That Have Never Been Booked
#### Purpose:
Identify vehicles that do not appear in the bookings table.

#### Concepts Used:

- NOT EXISTS
- Subquery
- ORDER BY

#### Explanation:
The query checks for vehicles where no matching record exists in the bookings table.
This is useful to identify unused or idle vehicles.

### 🔹 Query 3: Retrieve Available Cars Only

#### Purpose:
List vehicles that are:
- of type car
- currently available

#### Concepts Used:
- WHERE clause
- Multiple conditions using AND

#### Explanation:
This query filters vehicles based on their type and availability status, which is a common real-world requirement for rental systems.

### 🔹 Query 4: Vehicles with More Than 2 Bookings
#### Purpose:
Find vehicles that have been booked more than two times.

#### Concepts Used:
- GROUP BY
- Aggregate function COUNT
- HAVING clause

#### Explanation:
The query groups booking records by vehicle and counts the number of bookings per vehicle.
Only vehicles with more than two bookings are displayed, helping identify high-demand vehicles.

### Contact
For inquiries, reach me at: fahimatbd@gmail.com