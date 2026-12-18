CREATE TABLE DEPARTMENT (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE STDENT (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(15),
    DepartmentID INT,
    CONSTRAINT fk_student_dept
        FOREIGN KEY (DepartmentID) REFERENCES DEPARTMENT(DepartmentID)
);

CREATE TABLE COURSE (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    CONSTRAINT fk_course_dept
        FOREIGN KEY (DepartmentID) REFERENCES DEPARTMENT(DepartmentID)
);

CREATE TABLE ENROLMENT (
    StudentID INT,
    CourseID INT,
    Marks DECIMAL(5,2),
    PRIMARY KEY (StudentID, CourseID),
    CONSTRAINT fk_enrol_stdent
        FOREIGN KEY (StudentID) REFERENCES STDENT(StudentID),
    CONSTRAINT fk_enrol_course
        FOREIGN KEY (CourseID) REFERENCES COURSE(CourseID)
);


INSERT INTO DEPARTMENT (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mathematics');

INSERT INTO STDENT (StudentID, StudentName, Gender, DepartmentID) VALUES
(101, 'Alice Wanjiku', 'Female', 1),
(102, 'Brian Otieno', 'Male', 1),
(103, 'Cynthia Muthoni', 'Female', 2),
(104, 'David Kiprop', 'Male', 3);

INSERT INTO COURSE (CourseID, CourseName, DepartmentID) VALUES
(201, 'Database Systems', 1),
(202, 'Operating Systems', 1),
(203, 'Network Security', 2),
(204, 'Linear Algebra', 3);

INSERT INTO ENROLMENT (StudentID, CourseID, Marks) VALUES
(101, 201, 84.50),
(101, 202, 76.00),
(102, 201, 68.00),
(103, 203, 79.50),
(104, 204, 61.00);


SELECT *
FROM STDENT
WHERE Gender ='Female'
LIKE;


SELECT s.StudentID, s.StudentName, s.Gender, d.DepartmentName
FROM STDENT s
JOIN DEPARTMENT d ON s.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';



SELECT DISTINCT s.StudentID, s.StudentName, e.CourseID, e.Marks
FROM STDENT s
JOIN ENROLMENT e ON s.StudentID = e.StudentID
WHERE e.Marks > 70;

SELECT c.CourseID, c.CourseName, AVG(e.Marks) AS AverageMarks
FROM COURSE c
LEFT JOIN ENROLMENT e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName;


SELECT MAX(Marks) AS HighestMarks, MIN(Marks) AS LowestMarks
FROM ENROLMENT;


SELECT d.DepartmentID, d.DepartmentName, COUNT(s.StudentID) AS StudentCount
FROM DEPARTMENT d
LEFT JOIN STUDENT s ON d.DepartmentID = s.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

SELECT s.StudentName, c.CourseName, e.Marks
FROM ENROLMENT e
JOIN STUDENT s ON e.StudentID = s.StudentID
JOIN COURSE c ON e.CourseID = c.CourseID;
SHOW COLUMNS FROM STUDENT;


UPDATE ENROLMENT
SET Marks = 88.00
WHERE StudentID = 102 AND CourseID = 201;


DELETE FROM ENROLMENT
WHERE StudentID = 104 AND CourseID = 204;

CREATE VIEW StudentMarksView AS
SELECT s.StudentID, s.StudentName, c.CourseName, e.Marks
FROM ENROLMENT e
JOIN STUDENT s ON e.StudentID = s.StudentID
JOIN COURSE c ON e.CourseID = c.CourseID;

SELECT * FROM StudentMarksView;