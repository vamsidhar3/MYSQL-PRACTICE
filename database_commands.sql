-- database_commands.sql: 5+ useful database-level commands
SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS college_test;
USE college;
DROP DATABASE IF EXISTS college_test;
SELECT VERSION() AS mysql_version;