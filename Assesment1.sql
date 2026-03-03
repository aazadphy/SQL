CREATE DATABASE StudentManagement;
USE StudentManagement;
CREATE TABLE student(
   StudentID INT PRIMARY KEY,
   Name VARCHAR(50),
   Gender CHAR(1),
   Age INT NOT NULL,
   Grade VARCHAR(2),
   MathsScore INT,
   EnglishScore INT,
   ScienceScore INT
);
INSERT INTO student VALUES(1, "Aman", "M", 12, 7, 90, 82, 86);
INSERT INTO student VALUES(2, "Neha", "F", 12, 7, 70, 69, 76);
INSERT INTO student VALUES(3, "Bharti", "F", 12, 7, 92, 72, 83);
INSERT INTO student VALUES(4, "Sapna", "F", 12, 7, 80, 88, 67);
INSERT INTO student VALUES(5, "Nupur", "F", 13, 7, 78, 92, 59);
INSERT INTO student VALUES(6, "Ashis", "M", 12, 7, 96, 66, 86);
INSERT INTO student VALUES(7, "Suresh", "M", 13, 7, 64, 58, 77);
INSERT INTO student VALUES(8, "Kamal", "M", 12, 7, 77, 69, 69);
INSERT INTO student VALUES(9, "Urjit", "M", 11, 7, 85, 88, 89);
INSERT INTO student VALUES(10, "Amit", "M", 12, 7, 90, 78, 88);
SELECT * FROM student;
-- Query: Average score in each subject
SELECT 
    AVG(MathsScore) AS Avg_Maths,
    AVG(EnglishScore) AS Avg_English,
    AVG(ScienceScore) AS Avg_Science
FROM student;
-- Query: heighest total score
SELECT *,
       (MathsScore + EnglishScore + ScienceScore) AS TotalScore
FROM student
ORDER BY TotalScore DESC
LIMIT 1;
-- Query count student by grade
SELECT Grade, COUNT(*) AS StudentCount
FROM student
GROUP BY Grade;
-- Avg score by gender
SELECT Gender,
       AVG(MathsScore) AS Avg_Maths,
       AVG(EnglishScore) AS Avg_English,
       AVG(ScienceScore) AS Avg_Science
FROM student
GROUP BY Gender;
-- Student with Math >80
SELECT * 
FROM student
WHERE MathsScore > 80;
--  Update a students grade
UPDATE student
SET Grade = 8
WHERE StudentID = 4;
