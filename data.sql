-- Fictional sample data for Student Course Registration System
-- Run schema.sql before this file.
USE course_registration;

INSERT INTO Departments (department_id, department_name, building) VALUES
(1, 'Computer Science', 'A Building'),
(2, 'Mathematics', 'C Building'),
(3, 'Economics', 'B Building'),
(4, 'Engineering', 'D Building');

INSERT INTO Instructors (instructor_id, instructor_name, department_id) VALUES
(1, 'Rashad Hasanov', 1),
(2, 'Nigar Ismayilova', 1),
(3, 'Leyla Aliyeva', 2),
(4, 'Amina Karimova', 2),
(5, 'Farid Guliyev', 3),
(6, 'Kamran Mammadov', 4);

INSERT INTO Students (student_id, student_name, email) VALUES
('S101', 'Aysel Mammadova', 'aysel@uni.edu'),
('S102', 'Tural Karimov', 'tural@uni.edu'),
('S103', 'Leyla Huseynova', 'leyla@uni.edu'),
('S104', 'Murad Aliyev', 'murad@uni.edu'),
('S105', 'Nigar Abbasova', 'nigar@uni.edu'),
('S106', 'Rauf Ismayilov', 'rauf@uni.edu'),
('S107', 'Sabina Hasanli', 'sabina@uni.edu'),
('S108', 'Orkhan Mammadov', 'orkhan@uni.edu'),
('S109', 'Gunel Rahimova', 'gunel@uni.edu'),
('S110', 'Elvin Safarov', 'elvin@uni.edu'),
('S111', 'Amina Jafarova', 'amina@uni.edu'),
('S112', 'Kamran Huseynli', 'kamran@uni.edu'),
('S113', 'Zahra Aliyeva', 'zahra@uni.edu'),
('S114', 'Farid Mustafayev', 'farid@uni.edu'),
('S115', 'Samir Quliyev', 'samir@uni.edu');

INSERT INTO Student_Phones (student_id, phone_number) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-444-1122'),
('S105', '055-555-2211'),
('S106', '070-666-3322'),
('S107', '051-777-4433'),
('S108', '050-888-5544'),
('S109', '055-999-6655'),
('S110', '070-101-2020'),
('S111', '051-202-3030'),
('S112', '050-303-4040'),
('S113', '055-404-5050'),
('S114', '070-505-6060');

INSERT INTO Courses (course_id, course_code, course_title, credits, department_id, instructor_id) VALUES
(1, 'CS101', 'Introduction to Programming', 4, 1, 1),
(2, 'CS205', 'Database Systems', 3, 1, 2),
(3, 'CS210', 'Computer Networks', 4, 1, 1),
(4, 'CS310', 'Database Security', 3, 1, 2),
(5, 'MATH201', 'Linear Algebra', 3, 2, 3),
(6, 'MATH202', 'Discrete Mathematics', 4, 2, 4),
(7, 'ECON110', 'Microeconomics', 3, 3, 5),
(8, 'ECON220', 'Macroeconomics', 3, 3, 5),
(9, 'ENG101', 'Engineering Fundamentals', 4, 4, 6),
(10, 'ENG205', 'Digital Electronics', 3, 4, 6),
(11, 'CS330', 'Data Mining', 4, 1, 2),
(12, 'MATH310', 'Probability and Statistics', 3, 2, 3);

INSERT INTO Enrollments (student_id, course_id, semester, grade) VALUES
('S101', 1, 'Fall 2026', 91),
('S101', 2, 'Fall 2026', 88),
('S101', 3, 'Fall 2026', 93),
('S101', 5, 'Fall 2026', 78),
('S102', 1, 'Fall 2026', 65),
('S102', 2, 'Fall 2026', 88),
('S102', 4, 'Fall 2026', 84),
('S102', 6, 'Fall 2026', 90),
('S103', 5, 'Fall 2026', 95),
('S103', 7, 'Fall 2026', 82),
('S103', 1, 'Fall 2026', 89),
('S104', 1, 'Fall 2026', 76),
('S104', 3, 'Fall 2026', 81),
('S104', 6, 'Fall 2026', 86),
('S105', 2, 'Fall 2026', 92),
('S105', 4, 'Fall 2026', 94),
('S105', 5, 'Fall 2026', 87),
('S106', 3, 'Fall 2026', 73),
('S106', 8, 'Fall 2026', 80),
('S107', 1, 'Fall 2026', 98),
('S107', 2, 'Fall 2026', 96),
('S107', 6, 'Fall 2026', 91),
('S107', 9, 'Fall 2026', 89),
('S108', 7, 'Fall 2026', 75),
('S108', 8, 'Fall 2026', 79),
('S109', 9, 'Fall 2026', 85),
('S109', 10, 'Fall 2026', 88),
('S110', 3, 'Fall 2026', 90),
('S110', 4, 'Fall 2026', 92),
('S111', 5, 'Fall 2026', 94),
('S111', 6, 'Fall 2026', 90),
('S112', 1, 'Spring 2026', 83),
('S112', 2, 'Spring 2026', 87),
('S112', 11, 'Spring 2026', 91),
('S113', 3, 'Spring 2026', 89),
('S113', 5, 'Spring 2026', 93),
('S114', 7, 'Spring 2026', 78),
('S114', 9, 'Spring 2026', 82),
('S101', 11, 'Spring 2026', 96),
('S102', 10, 'Spring 2026', 85);
