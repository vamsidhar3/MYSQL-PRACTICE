-- views.sql: create, use, join view, filter view, drop view
CREATE OR REPLACE VIEW high_grade_student AS SELECT id, name, grade FROM student1 WHERE grade IN ('A+','A');
SELECT * FROM high_grade_student;
CREATE OR REPLACE VIEW student_enroll_view AS SELECT s.id, s.name, e.course_name, e.enroll_date FROM student1 s JOIN enrollment e ON s.id = e.student_id;
SELECT * FROM student_enroll_view WHERE course_name = 'data science';
DROP VIEW IF EXISTS student_enroll_view;