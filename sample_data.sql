INSERT INTO Course (course_id, course_code, course_name) VALUES
(1, 'MATH 110', 'College Algebra'),
(2, 'MATH 111', 'Trigonometry'),
(3, 'MATH 112', 'Calculus I'),
(4, 'MATH 113', 'Calculus II'),
(5, 'MATH 213', 'Linear Algebra'),
(6, 'MATH 290', 'Fundamentals of Mathematics'),
(7, 'MATH 302', 'Math for Engineers I'),
(8, 'MATH 303', 'Math for Engineers II'),
(9, 'MATH 314', 'Multivariable Calculus'),
(10, 'MATH 334', 'Differential Equations');

INSERT INTO Student (student_id, net_id, first_name, last_name) VALUES
(1, 'jsmith', 'John', 'Smith'),
(2, 'adoe', 'Alice', 'Doe'),
(3, 'bjohnson', 'Bob', 'Johnson'),
(4, 'mcarter', 'Mary', 'Carter'),
(5, 'rlee', 'Robert', 'Lee'),
(6, 'knguyen', 'Kim', 'Nguyen'),
(7, 'pchen', 'Paul', 'Chen'),
(8, 'lmorris', 'Laura', 'Morris');

INSERT INTO Employee (student_id, birthdate, salary, phone_number) VALUES
(1, '2002-04-15', 15.50, '555-123-4567'),
(2, '2003-08-22', 14.75, '555-234-5678'),
(3, '2001-11-10', 16.25, '555-345-6789'),
(4, '2002-06-30', 14.50, '555-456-7890'),
(5, '2003-01-19', 15.00, '555-567-8901'),
(6, '2001-09-03', 17.00, '555-678-9012');

INSERT INTO Secretary (student_id, door_access) VALUES
(1, 1),
(2, 0);

INSERT INTO Tutor (student_id, division, taken_290, problems_solved) VALUES
(3, 'Lower', 0, 150),
(4, 'Lower', 0, 75),
(5, 'Upper', 0, 200),
(6, 'Upper', 1, 320);

INSERT INTO Enrollment (student_id, course_code) VALUES
(1, 'MATH 112'),
(1, 'MATH 113'),
(2, 'MATH 112'),
(3, 'MATH 213'),
(3, 'MATH 290'),
(4, 'MATH 290'),
(5, 'MATH 314'),
(6, 'MATH 334'),
(7, 'MATH 213'),
(8, 'MATH 110');

INSERT INTO Shift (shift_id, student_id, weekday, start_time, end_time) VALUES
(1, 1, 'Monday', '09:00', '12:00'),
(2, 1, 'Wednesday', '13:00', '16:00'),
(3, 2, 'Tuesday', '10:00', '13:00'),
(4, 3, 'Thursday', '14:00', '17:00'),
(5, 4, 'Friday', '09:00', '12:00'),
(6, 5, 'Monday', '15:00', '18:00'),
(7, 6, 'Wednesday', '09:00', '12:00');

INSERT INTO Review (review_id, tutor_id, course_code, start_time, location, chapters) VALUES
(1, 3, 'MATH 213', '2025-10-05 18:00', 'TMCB 1170', '2.1-2.6'),
(2, 5, 'MATH 314', '2025-10-07 17:30', 'TMCB 155A', '3.1-3.8'),
(3, 6, 'MATH 334', '2025-10-10 16:00', 'TMCB 155A', '4.1-4.5'),
(4, 4, 'MATH 290', '2025-10-11 15:00', 'JKB 1104', NULL);