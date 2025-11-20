-- dml_operations.sql: inserts, updates, deletes, truncate, multi-row inserts
INSERT INTO student1(name,age,grade) VALUES ('raj',21,'B'),('neha',20,'A'),('kumar',22,'A+');
INSERT INTO student1(id,name,age,grade) SELECT id+100, CONCAT(name,'_arch'), age, grade FROM student1 WHERE grade = 'C';
UPDATE student1 SET marks = CASE WHEN id = 2 THEN 80 WHEN id = 3 THEN 85 ELSE marks END WHERE id IN (2,3);
DELETE FROM student1 WHERE id = 1;
TRUNCATE TABLE temp_student;