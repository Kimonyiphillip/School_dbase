Relational Database Schema – School Management System
Overview
This project is a relational database schema implemented in SQL for a School Management System. It demonstrates the use of:
- One-to-One relationships (Student ↔ StudentProfile)
- One-to-Many relationships (Department ↔ Course)
- Many-to-Many relationships (Student ↔ Course via Enrollment)
- Proper constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL

The schema is implemented in a single .sql file.
Files in this Repository
- school_db.sql → Contains:
  - CREATE DATABASE statement
  - CREATE TABLE statements with constraints
  - Relationship definitions
  - Sample data (INSERT statements)
  - Example queries to test the schema
How to Run
1. Clone this repository:
   git clone https://github.com/<your-username>/Relational-Database-Schema.git
2. Open MySQL (or MariaDB) client.
3. Run the SQL script:
   SOURCE school_db.sql;
Example Queries
Some included queries:
- List all students with their enrolled courses.
- Show departments and their courses.
- Count number of students per course.
- Find students not enrolled in any course.
Features
- Well-structured schema
- Referential integrity enforced
- Sample data for quick testing
- Queries to demonstrate relationships
Author
Name: phillip kimonyi
Date: 25th September 2025