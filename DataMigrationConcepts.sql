CREATE DATABASE LegacyDB;
USE LegacyDB;
CREATE TABLE Legacy_Students (
	StudentID INT,
	FullName NVARCHAR(100),
	CourseName NVARCHAR(100),
	InstructorName NVARCHAR(100),
	Grade CHAR(2)
);

INSERT INTO Legacy_Students VALUES 
(101, 'Asha Ramesh', 'Math', 'Dr. Kumar', 'A'),
(102, 'Ravi Teja', 'Physics', 'Dr. Mehta', 'B'),
(101, 'Asha Ramesh', 'Physics', 'Dr. Mehta', 'A'),
(103, 'Sneha Iyer', 'Chemistry', 'Dr. Rao', 'C'),
(104, 'Karthik Raj', 'Math', 'Dr. Kumar', 'B');


CREATE DATABASE NormalizedDB;
USE NormalizedDB;
CREATE TABLE Students (
	StudentID INT PRIMARY KEY,
	FullName NVARCHAR(100)
);

CREATE TABLE Courses (
	CourseID INT PRIMARY KEY IDENTITY,
	CourseName NVARCHAR(100)
);

CREATE TABLE Instructors (
	InstructorID INT PRIMARY KEY IDENTITY,
	InstructorName NVARCHAR(100)
);

CREATE TABLE Enrollments (
	EnrollmentID INT PRIMARY KEY IDENTITY,
	StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
	CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
	InstructorID INT FOREIGN KEY REFERENCES Instructors(InstructorID),
	Grade CHAR(2)
);


--Migration Script

--insert unique students
INSERT INTO Students (StudentID, FullName)
SELECT DISTINCT StudentID, FullName
FROM LegacyDB.dbo.Legacy_Students;

--insert unique courses
INSERT INTO Courses (CourseName)
SELECT DISTINCT CourseName
FROM LegacyDB.dbo.Legacy_Students;

--insert unique instructors
INSERT INTO Instructors (InstructorName)
SELECT DISTINCT InstructorName
FROM LegacyDB.dbo.Legacy_Students;

--insert enrollments with mapped foreign keys
INSERT INTO Enrollments (StudentID, CourseID, InstructorID, Grade)
SELECT ls.StudentID,
		c.CourseID,
		i.InstructorID,
		ls.Grade
FROM LegacyDB.dbo.Legacy_Students ls
JOIN Courses c ON ls.CourseName = c.CourseName
JOIN Instructors i ON ls.InstructorName = i.InstructorName;


--Data integrity validation queries

-- check student count
SELECT COUNT(*) AS StudentCount FROM Students;
SELECT COUNT(DISTINCT StudentID) AS StudentCount FROM LegacyDB.dbo.Legacy_Students;

--check course count
SELECT COUNT(*) AS CourseCount FROM Courses;
SELECT COUNT(DISTINCT CourseName) AS CourseCount FROM LegacyDB.dbo.Legacy_Students;

--check instructor count
SELECT COUNT(*) AS InstructorCount FROM Instructors;
SELECT COUNT(DISTINCT InstructorName) AS InstructorCount FROM LegacyDB.dbo.Legacy_Students;

--check enrollment count
SELECT COUNT(*) AS EnrollmentCount FROM Enrollments;
SELECT COUNT(*) AS ENrollmentCount FROM LegacyDB.dbo.Legacy_Students;