-- group_by_having.sql: grouping examples, rollup, having
SELECT grade, COUNT(*) AS tot_student FROM student1 GROUP BY grade;
SELECT grade, COUNT(*) AS tot_student FROM student1 GROUP BY grade HAVING COUNT(*) > 1;
SELECT grade, AVG(marks) AS avg_marks FROM student1 GROUP BY grade HAVING AVG(marks) >= 60;
SELECT grade, FLOOR(age/5)*5 AS age_bracket, COUNT(*) FROM student1 GROUP BY grade, age_bracket;
SELECT grade, COUNT(*) AS tot_student FROM student1 GROUP BY grade WITH ROLLUP;