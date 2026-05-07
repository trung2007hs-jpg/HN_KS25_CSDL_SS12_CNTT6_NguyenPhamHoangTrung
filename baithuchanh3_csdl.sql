DROP DATABASE QLSinhVien;
CREATE DATABASE QLSinhVien;
USE QLSinhVien;

CREATE TABLE Department(
	DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

CREATE TABLE Course(
	CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    Credits INT NOT NULL
);

CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

-- 1
CREATE VIEW ViewStudentBasic
AS SELECT s.StudentID, s.FullName, d.DeptName
FROM Student s
JOIN Department d
ON s.DeptID = d.DeptID;
SELECT * FROM ViewStudentBasic;

-- 2
CREATE INDEX idxFullName
ON Student(FullName);

-- 3
DELIMITER $$
CREATE PROCEDURE GetStudentsIT()
BEGIN
	SELECT FullName
    FROM Student
    WHERE DeptID IN (
		SELECT DeptID
        FROM Department
        WHERE DeptName = 'Information Technology'
	);
END $$
CALL GetStudentsIT();

-- 4
CREATE VIEW ViewStudentCountByDept
AS SELECT d.DeptName, COUNT(s.DeptID) AS TotalStudents
FROM Student s
JOIN Department d
ON s.DeptID = d.DeptID
GROUP BY s.DeptID;

SELECT * FROM ViewStudentCountByDept
ORDER BY TotalStudents DESC
LIMIT 1;

-- 5
DROP PROCEDURE GetTopScoreStudent;
DELIMITER $$
CREATE PROCEDURE GetTopScoreStudent(
	IN varCourseID VARCHAR(6)
)
BEGIN
	SELECT s.FullName, e.Score, c.CourseName
    FROM Enrollment e
    JOIN Student s
    ON
    JOIN Course c
    ON;
END $$





