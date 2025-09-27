CREATE TABLE Student ( -- Records students and their attributes
    student_id INTEGER PRIMARY KEY,
    net_id TEXT UNIQUE NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL
);

CREATE TABLE Employee ( -- Records employees and their attributes
    student_id INTEGER PRIMARY KEY,
    birthdate TEXT,
    salary NUMERIC NOT NULL, -- Hourly wage e.g. 14.50
    phone_number TEXT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Enrollment ( -- Stores which students are enrolled in which courses
    student_id INTEGER,
    course_code TEXT,
    PRIMARY KEY (student_id, course_code),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_code) REFERENCES Course(course_code)
);

CREATE TABLE Course ( -- Stores the names of courses serviced by the Math Lab
    course_id INTEGER PRIMARY KEY,
    course_code TEXT UNIQUE NOT NULL, -- e.g. MATH 213
    course_name TEXT UNIQUE NOT NULL -- e.g. Linear Algebra
);

CREATE TABLE Secretary ( -- Records secretaries and their attributes
    student_id INTEGER PRIMARY KEY,
    door_access INTEGER CHECK (door_access IN (0, 1)) NOT NULL, -- 0 for no access, 1 for access
    FOREIGN KEY (student_id) REFERENCES Employee(student_id)
);

CREATE TABLE Tutor ( -- Records tutors and their attributes
    student_id INTEGER PRIMARY KEY,
    division TEXT NOT NULL, -- Tutors are labeled as either 'Lower' or 'Upper' division
    taken_290 INTEGER CHECK (taken_290 IN (0, 1)) NOT NULL, -- 1 if they have taken MATH 290, 0 otherwise
    problems_solved INTEGER,
    FOREIGN KEY (student_id) REFERENCES Employee(student_id)
);

CREATE TABLE Shift ( -- Records shifts worked by employees
    shift_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    weekday TEXT NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Employee(student_id)
);

CREATE TABLE Review ( -- Documents review sessions taught by tutors.
    review_id INTEGER PRIMARY KEY,
    tutor_id INTEGER NOT NULL,
    course_code TEXT NOT NULL,
    start_time TEXT NOT NULL,
    location TEXT NOT NULL,
    chapters TEXT, -- e.g. 2.1-2.6, 3.1-3.8
    FOREIGN KEY (tutor_id) REFERENCES Tutor(student_id),
    FOREIGN KEY (course_code) REFERENCES Course(course_code)
);