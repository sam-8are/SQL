-- SQL Practice Guide: Basic to Advanced

-- 1. CREATE DATABASE
CREATE DATABASE PracticeDB;

-- 2. USE DATABASE
USE PracticeDB;

-- 3. CREATE TABLE
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);

-- 4. INSERT DATA
INSERT INTO Students VALUES (1, 'Samruddhi', 21, 'Pune');
INSERT INTO Students VALUES (2, 'Atharv', 22, 'Mumbai');
INSERT INTO Students VALUES (3, 'Riya', 20, 'Nashik');

-- 5. SELECT BASICS
SELECT * FROM Students;
SELECT Name, City FROM Students;

-- 6. WHERE CLAUSE
SELECT * FROM Students WHERE Age > 20;

-- 7. AND / OR
SELECT * FROM Students WHERE City='Pune' OR Age=22;

-- 8. ORDER BY
SELECT * FROM Students ORDER BY Age DESC;

-- 9. UPDATE
UPDATE Students SET City='Nagpur' WHERE StudentID=3;

-- 10. DELETE
DELETE FROM Students WHERE StudentID=2;

-- 11. ALTER TABLE
ALTER TABLE Students ADD Email VARCHAR(50);

-- 12. LIKE
SELECT * FROM Students WHERE Name LIKE 'S%';

-- 13. COUNT / AVG / MAX / MIN
SELECT COUNT(*) FROM Students;
SELECT AVG(Age) FROM Students;
SELECT MAX(Age) FROM Students;
SELECT MIN(Age) FROM Students;

-- 14. GROUP BY
SELECT City, COUNT(*) FROM Students GROUP BY City;

-- 15. HAVING
SELECT City, COUNT(*) 
FROM Students
GROUP BY City
HAVING COUNT(*) > 1;

-- 16. CREATE SECOND TABLE
CREATE TABLE Marks (
    StudentID INT,
    Score INT
);

INSERT INTO Marks VALUES (1, 85);
INSERT INTO Marks VALUES (3, 90);
INSERT INTO Marks VALUES (1, 95);

-- 17. INNER JOIN
SELECT s.Name, m.Score
FROM Students s
INNER JOIN Marks m ON s.StudentID = m.StudentID;

-- 18. LEFT JOIN
SELECT s.Name, m.Score
FROM Students s
LEFT JOIN Marks m ON s.StudentID = m.StudentID;

-- 19. RIGHT JOIN
SELECT s.Name, m.Score
FROM Students s
RIGHT JOIN Marks m ON s.StudentID = m.StudentID;

-- 20. FULL OUTER JOIN (depends on DB)
-- Example for PostgreSQL:
SELECT * FROM Students FULL OUTER JOIN Marks ON Students.StudentID = Marks.StudentID;

-- 21. UNION / UNION ALL
SELECT City FROM Students
UNION
SELECT City FROM Students;

SELECT City FROM Students
UNION ALL
SELECT City FROM Students;

-- 22. SUBQUERY
SELECT * FROM Students
WHERE Age = (SELECT MAX(Age) FROM Students);

-- 23. EXISTS
SELECT Name FROM Students s
WHERE EXISTS (SELECT 1 FROM Marks m WHERE s.StudentID = m.StudentID);

-- 24. CASE STATEMENT
SELECT Name,
CASE
    WHEN Age > 21 THEN 'Senior'
    ELSE 'Junior'
END AS Category
FROM Students;

-- 25. CREATE VIEW
CREATE VIEW StudentView AS
SELECT Name, Age FROM Students;

-- 26. INDEX
CREATE INDEX idx_city ON Students(City);

-- 27. STORED PROCEDURE (Syntax may vary)
-- Example for MySQL:
DELIMITER //
CREATE PROCEDURE GetStudentCount()
BEGIN
    SELECT COUNT(*) FROM Students;
END //
DELIMITER ;

28. TRIGGER
Example:
CREATE TRIGGER before_insert_students
BEFORE INSERT ON Students
FOR EACH ROW
SET NEW.City = UPPER(NEW.City);

29. TRANSACTION
START TRANSACTION;
UPDATE Students SET Age = Age + 1;
ROLLBACK;
-- or COMMIT;

-- 30. CONSTRAINTS
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Department VARCHAR(50),
    UNIQUE(Name)
);

-- 31. FOREIGN KEY
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

ALTER TABLE Employees ADD DeptID INT;
ALTER TABLE Employees ADD CONSTRAINT fk_dept FOREIGN KEY(DeptID) REFERENCES Department(DeptID);

-- 32. DEFAULT
ALTER TABLE Employees ADD JoiningDate DATE DEFAULT (CURRENT_DATE);

-- 33. CTE (Common Table Expression)
WITH SeniorStudents AS (
    SELECT * FROM Students WHERE Age > 20
)
SELECT * FROM SeniorStudents;

-- 34. RECURSIVE CTE
WITH RECURSIVE Numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM Numbers WHERE n < 10
)
SELECT * FROM Numbers;

-- 35. WINDOW FUNCTIONS
SELECT Name, Age,
       ROW_NUMBER() OVER (ORDER BY Age DESC) AS RowNum,
       RANK() OVER (ORDER BY Age DESC) AS AgeRank,
       DENSE_RANK() OVER (ORDER BY Age DESC) AS AgeDenseRank
FROM Students;

SELECT Name, Age,
       AVG(Age) OVER () AS OverallAvgAge,
       SUM(Age) OVER (PARTITION BY City) AS CityAgeSum
FROM Students;

-- 36. ADVANCED JOINS
-- SELF JOIN
SELECT s1.Name AS Student1, s2.Name AS Student2
FROM Students s1
JOIN Students s2 ON s1.City = s2.City AND s1.StudentID <> s2.StudentID;

-- CROSS JOIN
SELECT * FROM Students CROSS JOIN Marks;

-- 37. PARTITIONING (syntax differs by SQL engine)
-- Example for MySQL
CREATE TABLE Logs (
    ID INT,
    LogDate DATE
) PARTITION BY RANGE (YEAR(LogDate)) (
    PARTITION p2023 VALUES LESS THAN (2024),
    PARTITION p2024 VALUES LESS THAN (2025)
);

-- 38. FUNCTIONS
-- SCALAR FUNCTION
-- Example (MySQL):
-- DELIMITER //
CREATE FUNCTION GetAgeCategory(age INT)
RETURNS VARCHAR(10)
BEGIN
    RETURN IF(age > 21, 'Senior', 'Junior');
END //
DELIMITER ;

-- 39. STORED PROCEDURE (generic)
CREATE PROCEDURE GetStudentsByCity(IN cityName VARCHAR(20))
BEGIN
    SELECT * FROM Students WHERE City = cityName;
END;

40. TRIGGER
CREATE TRIGGER trg_before_insert_marks
BEFORE INSERT ON Marks
FOR EACH ROW
SET NEW.Score = IF(NEW.Score < 0, 0, NEW.Score);

-- 41. TRANSACTIONS ADVANCED
START TRANSACTION;
UPDATE Students SET Age = Age + 1;
SAVEPOINT AgeUpdate;
UPDATE Students SET City = 'Unknown';
ROLLBACK TO SAVEPOINT AgeUpdate;
COMMIT;

-- 42. NORMALIZATION NOTES
-- 1NF: No repeating groups
-- 2NF: No partial dependency (composite key)
-- 3NF: No transitive dependency
-- BCNF: Stronger version of 3NF

-- 43. ROLES & PERMISSIONS
-- CREATE USER 'sam' IDENTIFIED BY 'password';
GRANT SELECT, INSERT ON PracticeDB.* TO 'sam';
REVOKE INSERT ON PracticeDB.* FROM 'sam';

-- 44. BACKUP & RESTORE (varies by SQL)
-- MySQL Example:
mysqldump -u root -p PracticeDB > backup.sql;
mysql -u root -p PracticeDB < backup.sql;

-- 45. FULL-TEXT SEARCH (MySQL)
ALTER TABLE Students ADD FULLTEXT(Name);
SELECT * FROM Students WHERE MATCH(Name) AGAINST('Samruddhi');

-- 46. JSON OPERATIONS
-- MySQL
SELECT JSON_EXTRACT('{"name":"Sam"}', '$.name');

-- 47. TEMPORARY TABLE
CREATE TEMPORARY TABLE TempSample AS
SELECT * FROM Students WHERE Age > 20;

-- 48. MATERIALIZED VIEW (PostgreSQL example)
-- CREATE MATERIALIZED VIEW mv_students AS
SELECT * FROM Students;
REFRESH MATERIALIZED VIEW mv_students;

-- 49. UPSERT
-- PostgreSQL
INSERT INTO Students(StudentID, Name, Age, City)
VALUES (1,'Samruddhi',21,'Pune')
ON CONFLICT (StudentID) DO UPDATE SET Name='Updated';

-- 50. MERGE STATEMENT (SQL Server / Oracle)
-- MERGE INTO Students AS tgt
USING Marks AS src
ON tgt.StudentID = src.StudentID
WHEN MATCHED THEN UPDATE SET Age = Age + 1
WHEN NOT MATCHED THEN INSERT (StudentID) VALUES (src.StudentID);

