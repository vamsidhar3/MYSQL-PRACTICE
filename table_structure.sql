-- table_structure.sql: table creation, alteration, metadata
CREATE TABLE IF NOT EXISTS temp_student (id INT PRIMARY KEY, name VARCHAR(50));
ALTER TABLE student1 ADD COLUMN address VARCHAR(255);
ALTER TABLE student1 MODIFY COLUMN gmail VARCHAR(150);
DESCRIBE student1;
SHOW CREATE TABLE student1;