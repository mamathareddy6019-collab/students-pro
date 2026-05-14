CREATE DATABASE StudentManagementSystem1;

USE StudentManagementSystem1;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    course_duration VARCHAR(50)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_name VARCHAR(100),
    subject VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(100),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (first_name, last_name, gender, date_of_birth, email, phone, address)
VALUES ('Mamatha', 'Reddy', 'Female', '2003-05-12', 'mamatha@gmail.com', '9876543210', 'Nellore');

INSERT INTO Courses (course_name, course_duration)
VALUES ('Data Science', '6 Months');

INSERT INTO Faculty (faculty_name, subject, email)
VALUES ('Ramesh Kumar', 'SQL', 'ramesh@gmail.com');
