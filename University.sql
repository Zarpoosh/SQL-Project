-- ایجاد پایگاه داده
CREATE DATABASE University;
USE University;

-- student tabel
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Major VARCHAR(50),
    EnrollmentYear INT
);

-- Professors tabel
CREATE TABLE Professors (
    ProfessorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);

-- Courses tabel
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT,
    ProfessorID INT,
    FOREIGN KEY (ProfessorID) REFERENCES Professors(ProfessorID)
);




-- Professors
INSERT INTO Professors VALUES
(1, 'doctor', 'alavi', 'computer', '2010-09-01'),
(2, 'doctor', 'nuri', 'mathmatic', '2015-03-15'),
(3, 'doctor', 'rahimi', 'phisics', '2008-01-10'),
(4, 'doctor', 'mahdavi', 'chimistry', '2012-11-20');

-- Students
INSERT INTO Students VALUES
(101, 'mohammad', 'sadeghi', 'computer', 2020),
(102, 'fatemeh', 'karimi', 'mathmatic', 2021),
(103, 'amirmehdi', 'dehgan', 'phisics', 2019),
(104, 'minoo', 'zarpoosh', 'chimistry', 2022);

-- Courses
INSERT INTO Courses VALUES
(501, 'programming', 3, 1),
(502, 'data sciense ', 4, 2),
(503, 'phisics ', 3, 3),
(504, 'chimistry ', 4, 4);




--  SELECT (نمایش داده‌ها)
SELECT * FROM Students;
SELECT FirstName, LastName FROM Professors WHERE Department = 'computer';

--  UPDATE (به‌روزرسانی)
UPDATE Students
SET Major = 'مهندسی computer'
WHERE StudentID = 101;

--  DELETE (حذف)
DELETE FROM Students
WHERE EnrollmentYear < 2020;

--  JOIN (اتصال جداول)
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
JOIN Courses c ON s.Major = c.Department;

--  GROUP BY (گروه‌بندی)
SELECT Department, COUNT(*) AS ProfessorCount
FROM Professors
GROUP BY Department;

--  ORDER BY (مرتب‌سازی)
SELECT * FROM Courses
ORDER BY CreditHours DESC;

-- LIKE (جستجوی الگویی)
SELECT * FROM Students
WHERE LastName LIKE 'm%';

--  BETWEEN (محدوده)
SELECT * FROM Students
WHERE EnrollmentYear BETWEEN 2020 AND 2022;