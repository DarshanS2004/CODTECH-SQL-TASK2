-- Create Database
CREATE DATABASE PlacementAnalyticsDB;
GO

USE PlacementAnalyticsDB;
GO

-- Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);
GO

-- Create Companies Table
CREATE TABLE Companies (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(100)
);
GO

-- Create Placements Table
CREATE TABLE Placements (
    PlacementID INT PRIMARY KEY,
    StudentID INT,
    CompanyID INT,
    Package DECIMAL(10,2),
    PlacementYear INT,

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (CompanyID)
    REFERENCES Companies(CompanyID)
);
GO

-- Insert Student Data
INSERT INTO Students VALUES
(1, 'Darshan', 'Data Science', 8.9),
(2, 'Rahul', 'Computer Science', 8.5),
(3, 'Sneha', 'AI & ML', 9.1),
(4, 'Anjali', 'Information Science', 8.2),
(5, 'Kiran', 'Data Science', 9.3);
GO

-- Insert Company Data
INSERT INTO Companies VALUES
(101, 'Google'),
(102, 'Amazon'),
(103, 'Infosys'),
(104, 'Microsoft');
GO

-- Insert Placement Data
INSERT INTO Placements VALUES
(1, 1, 101, 18.5, 2026),
(2, 2, 102, 12.0, 2026),
(3, 3, 104, 22.0, 2026),
(4, 4, 103, 6.5, 2026),
(5, 5, 101, 20.0, 2026);
GO

-- Verify Tables
SELECT * FROM Students;
SELECT * FROM Companies;
SELECT * FROM Placements;
GO

-- WINDOW FUNCTIONS

-- Rank Students by Package
SELECT
    S.StudentName,
    S.Department,
    P.Package,

    RANK() OVER (ORDER BY P.Package DESC) AS PackageRank

FROM Placements P
JOIN Students S
ON P.StudentID = S.StudentID;
GO

-- Department Wise Average Package
SELECT
    S.Department,
    AVG(P.Package) OVER(PARTITION BY S.Department) AS AvgPackage

FROM Students S
JOIN Placements P
ON S.StudentID = P.StudentID;
GO

-- SUBQUERIES

-- Students With Above Average Package
SELECT
    StudentID,
    Package

FROM Placements

WHERE Package >
(
    SELECT AVG(Package)
    FROM Placements
);
GO

-- CTE (COMMON TABLE EXPRESSION)

-- Placement Report Using CTE
WITH PlacementReport AS
(
    SELECT
        S.StudentName,
        C.CompanyName,
        P.Package

    FROM Placements P

    JOIN Students S
    ON P.StudentID = S.StudentID

    JOIN Companies C
    ON P.CompanyID = C.CompanyID
)

SELECT *
FROM PlacementReport
WHERE Package > 10;
GO

-- ADVANCED ANALYTICS

-- Highest Package
SELECT TOP 1
    S.StudentName,
    P.Package

FROM Placements P
JOIN Students S
ON P.StudentID = S.StudentID

ORDER BY P.Package DESC;
GO

-- Company Wise Hiring Count
SELECT
    C.CompanyName,
    COUNT(*) AS TotalHires

FROM Placements P
JOIN Companies C
ON P.CompanyID = C.CompanyID

GROUP BY C.CompanyName;
GO

-- Department Placement Count
SELECT
    S.Department,
    COUNT(*) AS PlacementCount

FROM Placements P
JOIN Students S
ON P.StudentID = S.StudentID

GROUP BY S.Department;
GO