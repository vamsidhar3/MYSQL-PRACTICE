-- project.sql
-- Full project: create database, tables, seed data, updates, and sample view.

CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE IF NOT EXISTS student1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  age INT,
  grade VARCHAR(10),
  marks INT,
  gmail VARCHAR(100)
);

INSERT INTO student1(id,name,age,grade) VALUES
(1,'varun',19,'A+'),
(2,'vamsi',22,'A'),
(3,'appi',22,'A'),
(4,'pavan',25,'B+'),
(5,'siddu',24,'B'),
(6,'sathwik',23,'C');

UPDATE student1 SET marks = CASE WHEN id = 2 THEN 50 WHEN id = 3 THEN 60 WHEN id = 4 THEN 70 END WHERE id IN (2,3,4);

UPDATE student1 SET gmail = 'vamsi@gmail.com' WHERE id = 2;
UPDATE student1 SET gmail = 'appi@gmail.com' WHERE id = 3;
UPDATE student1 SET gmail = 'pavan@gmail.com' WHERE id = 4;

CREATE TABLE IF NOT EXISTS enrollment (
  enroll_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  course_name VARCHAR(50),
  enroll_date DATE,
  FOREIGN KEY (student_id) REFERENCES student1(id)
);

INSERT INTO enrollment(student_id,course_name,enroll_date) VALUES
(2,'data science','2022-05-20'),
(3,'devops','2025-03-25'),
(3,'web development','2024-02-09'),
(4,'analyst','2021-04-27'),
(5,'AIML','2020-10-31');

CREATE OR REPLACE VIEW high_grade_student AS SELECT id, name, grade FROM student1 WHERE grade IN ('A+','A');
