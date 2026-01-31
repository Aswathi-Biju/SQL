-- create database UniversityDB;
-- creating table
create table STUDENTS (student_id int primary key, student_name varchar(50), 
department varchar(20), year_of_study year, email varchar(100) not null, gender char, DOB date);

create table INSTRUCTORS (instructor_id int primary key, instructor_name varchar(50), 
department varchar(20), experience_years year, salary float);

create table COURSES (course_id int primary key, course_name varchar(50),
department varchar(20), credits int not null, instructor_id int not null, 
foreign key(instructor_id) references INSTRUCTORS(instructor_id));

create table ENROLLMENTS (enrollment_id int primary key, student_id int, 
course_id int, semester varchar(5), academic_yr varchar(10),
foreign key(student_id) references STUDENTS(student_id),
foreign key(course_id) references COURSES(course_id));

create table MARKS (mark_id int primary key, enrollment_id int not null, 
internal_marks int, external_marks int, total_marks int, grade char);

-- viewing the table
DESC STUDENTS;
DESC INSTRUCTORS;
DESC COURSES;
DESC ENROLLMENTS;

-- altering/editing the table
alter table STUDENTS add phone_number varchar(15);
alter table INSTRUCTORS modify salary decimal(10,2);
alter table STUDENTS rename column year_of_study to current_year;
alter table STUDENTS drop column DOB;

-- after editing, viewing the table
DESC STUDENTS;
DESC INSTRUCTORS;
DESC COURSES;
DESC ENROLLMENTS;

-- inserting data to each table
INSERT INTO STUDENTS 
(student_id, student_name, department, current_year, email, gender, phone_number)
VALUES
(1, 'Aarav Menon', 'Computer Science', 2, 'aarav@uni.com', 'M', '9876543210'),
(2, 'Diya Nair', 'Computer Science', 3, 'diya@uni.com', 'F', '9876543211'),
(3, 'Rohan Verma', 'Electronics', 1, 'rohan@uni.com', 'M', '9876543212'),
(4, 'Sneha Pillai', 'Mechanical', 4, 'sneha@uni.com', 'F', '9876543213'),
(5, 'Karthik S', 'Computer Science', 2, 'karthik@uni.com', 'M', '9876543214'),
(6, 'Meera Iyer', 'Electronics', 3, 'meera@uni.com', 'F', '9876543215'),
(7, 'Arjun Rao', 'Mechanical', 1, 'arjun@uni.com', 'M', '9876543216'),
(8, 'Ananya Das', 'Civil', 4, 'ananya@uni.com', 'F', '9876543217');

INSERT INTO INSTRUCTORS
(instructor_id, instructor_name, department, experience_years, salary)
VALUES
(101, 'Dr. Suresh Kumar', 'Computer Science', 10, 90000),
(102, 'Dr. Priya Sharma', 'Electronics', 7, 80000),
(103, 'Dr. Ravi Nair', 'Mechanical', 12, 95000),
(104, 'Dr. Neha Gupta', 'Civil', 5, 70000);

INSERT INTO COURSES
(course_id, course_name, department, credits, instructor_id)
VALUES
(201, 'Data Structures', 'Computer Science', 4, 101),
(202, 'Database Systems', 'Computer Science', 3, 101),
(203, 'Digital Electronics', 'Electronics', 4, 102),
(204, 'Signals and Systems', 'Electronics', 3, 102),
(205, 'Thermodynamics', 'Mechanical', 4, 103),
(206, 'Structural Engineering', 'Civil', 3, 104);

INSERT INTO ENROLLMENTS
(enrollment_id, student_id, course_id, semester, academic_yr)
VALUES
(301, 1, 201, 'S3', '2024-25'),
(302, 1, 202, 'S3', '2024-25'),
(303, 2, 201, 'S5', '2024-25'),
(304, 2, 202, 'S5', '2024-25'),
(305, 3, 203, 'S1', '2024-25'),
(306, 3, 204, 'S1', '2024-25'),
(307, 4, 205, 'S7', '2024-25'),
(308, 5, 201, 'S3', '2024-25'),
(309, 5, 202, 'S3', '2024-25'),
(310, 6, 203, 'S5', '2024-25'),
(311, 7, 205, 'S1', '2024-25'),
(312, 8, 206, 'S7', '2024-25');

INSERT INTO MARKS
(mark_id, enrollment_id, internal_marks, external_marks, total_marks, grade)
VALUES
(401, 301, 40, 45, 85, 'A'),
(402, 302, 35, 40, 75, 'B'),
(403, 303, 45, 48, 93, 'A'),
(404, 304, 20, 30, 50, 'C'),
(405, 305, 18, 22, 40, 'F'),
(406, 306, 25, 35, 60, 'C'),
(407, 307, 42, 46, 88, 'A'),
(408, 308, 30, 32, 62, 'C'),
(409, 309, 44, 49, 93, 'A'),
(410, 310, 28, 30, 58, 'C'),
(411, 311, 15, 20, 35, 'F'),
(412, 312, 38, 40, 78, 'B');

-- selecting all the data to view
select * from STUDENTS;
select * from INSTRUCTORS;
select * from COURSES;
select * from ENROLLMENTS;
select * from MARKS;

-- doing different operations
select * from STUDENTS where department='Computer Science';

select course_id, course_name from COURSES where credits>3;

select instructor_id, instructor_name from INSTRUCTORS where experience_years>5;

select student_id, student_name, email from STUDENTS where current_year>=2;

SELECT * FROM STUDENTS ORDER BY current_year DESC;

SELECT * FROM INSTRUCTORS ORDER BY salary DESC;

SELECT * FROM COURSES ORDER BY credits ASC, course_name ASC;

SELECT department, AVG(salary) AS avg_salary FROM INSTRUCTORS GROUP BY department;

SELECT department, COUNT(*) AS student_count FROM STUDENTS GROUP BY department;

SELECT c.course_name,
       MAX(m.total_marks) AS max_marks,
       MIN(m.total_marks) AS min_marks,
       AVG(m.total_marks) AS avg_marks
FROM COURSES c JOIN ENROLLMENTS e ON c.course_id = e.course_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id GROUP BY c.course_name;

SELECT c.course_name, COUNT(e.student_id) AS total_students FROM COURSES c
JOIN ENROLLMENTS e ON c.course_id = e.course_id GROUP BY c.course_name;

SELECT department, COUNT(*) AS student_count
FROM STUDENTS
GROUP BY department
HAVING COUNT(*) > 2;

SELECT c.course_name, AVG(m.total_marks) AS avg_marks
FROM COURSES c
JOIN ENROLLMENTS e ON c.course_id = e.course_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_name
HAVING AVG(m.total_marks) > 70;

SELECT i.instructor_name, COUNT(c.course_id) AS course_count
FROM INSTRUCTORS i
JOIN COURSES c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_name
HAVING COUNT(c.course_id) > 1;

SELECT DISTINCT s.student_name
FROM STUDENTS s
JOIN ENROLLMENTS e ON s.student_id = e.student_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id
WHERE m.total_marks >
      (SELECT AVG(total_marks) FROM MARKS);
    
SELECT c.course_name
FROM COURSES c
JOIN ENROLLMENTS e ON c.course_id = e.course_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_name
ORDER BY AVG(m.total_marks) DESC
LIMIT 1;

SELECT DISTINCT s.student_name
FROM STUDENTS s
JOIN ENROLLMENTS e ON s.student_id = e.student_id
JOIN COURSES c ON e.course_id = c.course_id
JOIN INSTRUCTORS i ON c.instructor_id = i.instructor_id
WHERE s.department = i.department;

UPDATE INSTRUCTORS
SET salary = salary * 1.10
WHERE experience_years > 8;

UPDATE MARKS
SET grade =
CASE
    WHEN total_marks >= 85 THEN 'A'
    WHEN total_marks BETWEEN 70 AND 84 THEN 'B'
    WHEN total_marks BETWEEN 50 AND 69 THEN 'C'
    ELSE 'F'
END;

DELETE FROM ENROLLMENTS
WHERE enrollment_id IN (
    SELECT enrollment_id
    FROM MARKS
    WHERE grade = 'F'
);

DELETE FROM STUDENTS
WHERE student_id NOT IN (
    SELECT DISTINCT student_id
    FROM ENROLLMENTS
);

SELECT s.student_name, AVG(m.total_marks) AS avg_marks
FROM STUDENTS s
JOIN ENROLLMENTS e ON s.student_id = e.student_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_name
ORDER BY avg_marks DESC
LIMIT 3;

SELECT s.department, AVG(m.total_marks) AS dept_avg
FROM STUDENTS s
JOIN ENROLLMENTS e ON s.student_id = e.student_id
JOIN MARKS m ON e.enrollment_id = m.enrollment_id
GROUP BY s.department
ORDER BY dept_avg DESC
LIMIT 1;

SELECT s.student_name
FROM STUDENTS s
WHERE NOT EXISTS (
    SELECT c.course_id
    FROM COURSES c
    WHERE c.department = s.department
    AND c.course_id NOT IN (
        SELECT e.course_id
        FROM ENROLLMENTS e
        WHERE e.student_id = s.student_id
    )
);






