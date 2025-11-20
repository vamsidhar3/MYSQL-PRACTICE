-- joins.sql: inner, left, right, union, self-join, cross-join
SELECT s.id, s.name, e.course_name, e.enroll_date FROM student1 s INNER JOIN enrollment e ON s.id = e.student_id;
SELECT s.id, s.name, e.course_name FROM student1 s LEFT JOIN enrollment e ON s.id = e.student_id;
SELECT s.id, s.name, e.course_name FROM student1 s RIGHT JOIN enrollment e ON s.id = e.student_id;
SELECT s.id, s.name, e.course_name FROM student1 s LEFT JOIN enrollment e ON s.id = e.student_id UNION SELECT s.id, s.name, e.course_name FROM student1 s RIGHT JOIN enrollment e ON s.id = e.student_id;
SELECT a.id AS id1, a.name AS name1, b.id AS id2, b.name AS name2 FROM student1 a JOIN student1 b ON a.age = b.age AND a.id <> b.id;