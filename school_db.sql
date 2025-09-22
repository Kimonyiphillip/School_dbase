-- Create database
CREATE DATABASE school_db;
USE school_db;

-- Table: Department
CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Table: Course (One Department -> Many Courses)
CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON DELETE CASCADE
);

-- Table: Student
CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Table: StudentProfile (One-to-One with Student)
CREATE TABLE StudentProfile (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    address VARCHAR(200),
    CONSTRAINT fk_profile_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id)
        ON DELETE CASCADE
);

-- Table: Enrollment (Many-to-Many: Student <-> Course)
CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES Course(course_id)
        ON DELETE CASCADE,
    CONSTRAINT uc_student_course UNIQUE (student_id, course_id)
);

--sample data

-- Insert Departments
INSERT INTO Department (department_name) VALUES 
('Computer Science'),
('Mathematics'),
('Physics');

-- Insert Courses
INSERT INTO Course (course_name, credits, department_id) VALUES
('Database Systems', 3, 1),
('Data Structures', 4, 1),
('Linear Algebra', 3, 2),
('Quantum Mechanics', 4, 3);

-- Insert Students
INSERT INTO Student (first_name, last_name, email) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com'),
('Bob', 'Smith', 'bob.smith@example.com'),
('Charlie', 'Brown', 'charlie.brown@example.com');

-- Insert Student Profiles (One-to-One with Student)
INSERT INTO StudentProfile (student_id, date_of_birth, address) VALUES
(1, '2000-05-12', '123 Main Street'),
(2, '1999-11-23', '456 Park Avenue'),
(3, '2001-02-15', '789 Oak Road');

-- Insert Enrollments (Many-to-Many)
INSERT INTO Enrollment (student_id, course_id) VALUES
(1, 1), -- Alice in Database Systems
(1, 2), -- Alice in Data Structures
(2, 3), -- Bob in Linear Algebra
(3, 1), -- Charlie in Database Systems
(3, 4); -- Charlie in Quantum Mechanics
