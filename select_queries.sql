-- select_queries.sql: basic selects, where, like, order, limit, distinct
SELECT * FROM student1;
SELECT id, name, age FROM student1 WHERE name LIKE 'v%';
SELECT DISTINCT grade FROM student1;
SELECT * FROM student1 ORDER BY age DESC LIMIT 5 OFFSET 0;
SELECT id, name FROM student1 WHERE age BETWEEN 20 AND 24;