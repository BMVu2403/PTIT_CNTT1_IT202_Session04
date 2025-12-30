DROP DATABASE IF EXISTS OnlineLearning;
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

DROP TABLE IF EXISTS Result;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description VARCHAR(255),
    total_sessions INT,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(4,2),
    final_score DECIMAL(4,2),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1,'Nguyễn Văn A','2003-05-12','a.nguyen@gmail.com'),
(2,'Trần Thị B','2002-11-20','b.tran@gmail.com'),
(3,'Lê Minh C','2003-01-15','c.le@gmail.com'),
(4,'Phạm Quốc D','2001-08-08','d.pham@gmail.com'),
(5,'Hoàng Thị E','2002-03-30','e.hoang@gmail.com');

INSERT INTO Instructor VALUES
(1,'Thầy Nguyễn Văn X','x.nguyen@uni.edu'),
(2,'Cô Trần Thị Y','y.tran@uni.edu'),
(3,'Thầy Lê Minh Z','z.le@uni.edu'),
(4,'Cô Phạm Thị M','m.pham@uni.edu'),
(5,'Thầy Hoàng Văn N','n.hoang@uni.edu');

INSERT INTO Course VALUES
(1,'Lập trình C','C căn bản',30,1),
(2,'Cơ sở dữ liệu','SQL và thiết kế CSDL',25,2),
(3,'Java cơ bản','OOP với Java',28,3),
(4,'Web cơ bản','HTML CSS JS',20,4),
(5,'Hệ quản trị MySQL','MySQL nâng cao',22,5);

INSERT INTO Enrollment VALUES
(1,1,1,'2024-09-01'),
(2,1,2,'2024-09-02'),
(3,2,3,'2024-09-03'),
(4,3,4,'2024-09-04'),
(5,4,5,'2024-09-05');

INSERT INTO Result VALUES
(1,1,1,7.5,8.0),
(2,1,2,8.0,8.5),
(3,2,3,6.5,7.0),
(4,3,4,9.0,9.2),
(5,4,5,7.0,7.8);

UPDATE Student
SET email = 'new.email@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'SQL từ cơ bản đến nâng cao'
WHERE course_id = 2;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 3 AND course_id = 4;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 5;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 5;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
