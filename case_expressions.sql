-- case_expressions.sql: performance labels, simple case, order by case, update with case, nested case
SELECT name, marks, CASE WHEN marks >= 90 THEN 'Outstanding' WHEN marks BETWEEN 75 AND 89 THEN 'Excellent' WHEN marks BETWEEN 60 AND 74 THEN 'Average' ELSE 'Needs Improvement' END AS performance FROM student1;
SELECT name, CASE grade WHEN 'A+' THEN 'Top' WHEN 'A' THEN 'Good' ELSE 'Other' END AS grade_label FROM student1;
SELECT * FROM student1 ORDER BY CASE grade WHEN 'A+' THEN 1 WHEN 'A' THEN 2 WHEN 'B+' THEN 3 ELSE 4 END, name;
UPDATE student1 SET marks = CASE WHEN id = 2 THEN 80 WHEN id = 3 THEN 85 ELSE marks END WHERE id IN (2,3);
SELECT name, CASE WHEN marks IS NULL THEN 'No marks' WHEN marks >= 75 THEN 'Scholar' ELSE 'Regular' END AS status FROM student1;