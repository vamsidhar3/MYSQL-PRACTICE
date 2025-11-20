-- subqueries.sql: IN, correlated, scalar, EXISTS, derived table
SELECT * FROM student1 WHERE id IN (SELECT student_id FROM enrollment WHERE course_name = 'data science');
SELECT * FROM student1 s WHERE s.age > (SELECT AVG(age) FROM student1);
SELECT name, (SELECT COUNT(*) FROM enrollment e WHERE e.student_id = s.id) AS enroll_count FROM student1 s;
SELECT name FROM student1 s WHERE EXISTS (SELECT 1 FROM enrollment e WHERE e.student_id = s.id AND e.course_name = 'devops');
SELECT t.grade, AVG(t.marks) AS avg_marks FROM (SELECT grade, marks FROM student1 WHERE marks IS NOT NULL) t GROUP BY t.grade;