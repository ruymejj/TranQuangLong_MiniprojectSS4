CREATE DATABASE OnlineLearning;
USE OnlineLearning

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_date DATE,
    email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(255) NOT NULL,
    description TEXT,
    total_sessions INT,
    teacher_id VARCHAR(10),
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    midterm_score DECIMAL(3,1),
    final_score DECIMAL(3,1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
        REFERENCES Enrollment(student_id, course_id),
    CHECK (midterm_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10)
);

INSERT INTO Student VALUES
('S001','Nguyen Van A','2000-01-01','a@gmail.com'),
('S002','Tran Thi B','2001-02-02','b@gmail.com'),
('S003','Le Van C','2000-03-03','c@gmail.com'),
('S004','Pham Thi D','2002-04-04','d@gmail.com'),
('S005','Hoang Van E','2001-05-05','e@gmail.com');

INSERT INTO Teacher VALUES
('T001','Nguyen Teacher','t1@gmail.com'),
('T002','Tran Teacher','t2@gmail.com'),
('T003','Le Teacher','t3@gmail.com'),
('T004','Pham Teacher','t4@gmail.com'),
('T005','Hoang Teacher','t5@gmail.com');

INSERT INTO Course VALUES
('C001','SQL Basics','Learn SQL',20,'T001'),
('C002','Java Core','Java fundamental',25,'T002'),
('C003','Web Dev','HTML CSS JS',30,'T003'),
('C004','Python','Python basic',20,'T004'),
('C005','Data Analysis','Analyze data',35,'T005');

INSERT INTO Enrollment VALUES
('S001','C001','2026-04-01'),
('S001','C002','2026-04-02'),
('S002','C001','2026-04-01'),
('S003','C003','2026-04-03'),
('S004','C004','2026-04-04');

INSERT INTO Result VALUES
('S001','C001',8,9),
('S001','C002',7,8),
('S002','C001',6,7),
('S003','C003',9,9),
('S004','C004',5,6);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 'S001';

UPDATE Course
SET description = 'Updated SQL course'
WHERE course_id = 'C001';

UPDATE Result
SET final_score = 10
WHERE student_id = 'S001' AND course_id = 'C001';

DELETE FROM Enrollment
WHERE student_id = 'S004' AND course_id = 'C004';

DELETE FROM Result
WHERE student_id = 'S004' AND course_id = 'C004';

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;