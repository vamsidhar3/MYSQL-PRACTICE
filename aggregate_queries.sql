-- aggregate_queries.sql: count, sum, max, min, avg and group aggregation
SELECT COUNT(*) AS total_students FROM student1;
SELECT MAX(marks) AS highest_marks FROM student1;
SELECT MIN(age) AS youngest FROM student1;
SELECT AVG(age) AS avg_age FROM student1;
SELECT grade, SUM(IFNULL(marks,0)) AS total_marks FROM student1 GROUP BY grade;