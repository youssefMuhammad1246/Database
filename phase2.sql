
-- ============================================
-- LANGUAGE SCHOOL DATABASE
-- PHASE 1 - DATABASE CREATION
-- ============================================

USE master;
GO

CREATE DATABASE language_school2;
use language_school2;

ON PRIMARY
(
    NAME = LanguageSchool_Primary,
    FILENAME = 'C:\SQLData\LanguageSchool.mdf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
),

FILEGROUP FG_LanguageSchool
(
    NAME = LanguageSchool_Secondary,
    FILENAME = 'C:\SQLData\LanguageSchool.ndf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
)

LOG ON
(
    NAME = LanguageSchool_Log1,
    FILENAME = 'C:\SQLData\LanguageSchool_Log1.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
),
(
    NAME = LanguageSchool_Log2,
    FILENAME = 'C:\SQLData\LanguageSchool_Log2.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
);




CREATE TABLE STUDENTS
(
    StudentID INT IDENTITY(1,1) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    DateOfBirth DATE NOT NULL,

    RegistrationDate DATE NOT NULL CONSTRAINT DF_Students_RegistrationDate DEFAULT GETDATE(),
    CONSTRAINT STUDENTS_PK PRIMARY KEY (StudentID),
    CONSTRAINT Students_Email_UQ UNIQUE (Email),
    CONSTRAINT Students_Phone_UQ UNIQUE (Phone)
)




CREATE TABLE TEACHERS
(
    TeacherID INT IDENTITY(1,1) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,

    HireDate DATE NOT NULL CONSTRAINT DF_Teachers_HireDate DEFAULT GETDATE(),
    CONSTRAINT TEACHERS_PK PRIMARY KEY (TeacherID),
    CONSTRAINT Teachers_Email_UQ UNIQUE (Email)
)




CREATE TABLE LANGUAGES
(
    LanguageID INT IDENTITY(1,1) NOT NULL,
    LanguageName VARCHAR(50) NOT NULL,
    Description VARCHAR(200) NULL,

    CONSTRAINT LANGUAGES_PK PRIMARY KEY (LanguageID),
    CONSTRAINT Languages_Name_UQ UNIQUE (LanguageName)
)




CREATE TABLE LEVELS
(
    LevelID INT IDENTITY(1,1) NOT NULL,
    LanguageID INT NOT NULL,
    LevelName VARCHAR(50) NOT NULL,
    LevelNumber INT NOT NULL,

    CONSTRAINT LEVELS_PK PRIMARY KEY (LevelID),
    CONSTRAINT Levels_Languages_FK FOREIGN KEY (LanguageID) REFERENCES LANGUAGES(LanguageID),
    CONSTRAINT Levels_LevelNumber_CK CHECK (LevelNumber >= 1),
    CONSTRAINT Levels_Language_Number_UQ UNIQUE (LanguageID, LevelNumber),
    CONSTRAINT Levels_Language_Name_UQ UNIQUE (LanguageID, LevelName)
)




CREATE TABLE CLASSES
(
    ClassID INT IDENTITY(1,1) NOT NULL,
    TeacherID INT NOT NULL,
    LevelID INT NOT NULL,
    ClassCode VARCHAR(20) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Capacity INT NOT NULL,

    CONSTRAINT CLASSES_PK PRIMARY KEY (ClassID),
    CONSTRAINT Classes_Teachers_FK FOREIGN KEY (TeacherID) REFERENCES TEACHERS(TeacherID),
    CONSTRAINT Classes_Levels_FK FOREIGN KEY (LevelID) REFERENCES LEVELS(LevelID),
    CONSTRAINT Classes_ClassCode_UQ UNIQUE (ClassCode),
    CONSTRAINT Classes_Price_CK CHECK (Price > 0),
    CONSTRAINT Classes_Capacity_CK CHECK (Capacity > 0),
    CONSTRAINT Classes_Dates_CK CHECK (EndDate >= StartDate)
)




CREATE TABLE ENROLLMENTS
(
    EnrollmentID INT IDENTITY(1,1) NOT NULL,
    StudentID INT NOT NULL,
    ClassID INT NOT NULL,

    EnrollmentDate DATE NOT NULL CONSTRAINT Enrollments_Date_DF DEFAULT GETDATE(),
    EnrollmentStatus VARCHAR(20) NOT NULL CONSTRAINT Enrollments_Status_DF DEFAULT 'Active',

    CONSTRAINT ENROLLMENTS_PK PRIMARY KEY (EnrollmentID),
    CONSTRAINT Enrollments_Students_FK FOREIGN KEY (StudentID) REFERENCES STUDENTS(StudentID),
    CONSTRAINT Enrollments_Classes_FK FOREIGN KEY (ClassID) REFERENCES CLASSES(ClassID),
    CONSTRAINT Enrollments_Student_Class_UQ UNIQUE (StudentID, ClassID),
    CONSTRAINT Enrollments_Status_CK CHECK ( EnrollmentStatus IN ('Active', 'Completed', 'Cancelled'))
)




CREATE TABLE PAYMENTS
(
    PaymentID INT IDENTITY(1,1) NOT NULL,
    EnrollmentID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL,

    PaymentDate DATE NOT NULL CONSTRAINT Payments_Date_DF DEFAULT GETDATE(),
    PaymentStatus VARCHAR(20) NOT NULL CONSTRAINT Payments_Status_DF DEFAULT 'Pending',

    CONSTRAINT PAYMENTS_PK PRIMARY KEY (PaymentID),
    CONSTRAINT Payments_Enrollments_FK FOREIGN KEY (EnrollmentID) REFERENCES ENROLLMENTS(EnrollmentID),
    CONSTRAINT Payments_Amount_CK CHECK (Amount > 0),
    CONSTRAINT Payments_Method_CK CHECK (PaymentMethod IN ('Cash', 'Card', 'Bank Transfer')),
    CONSTRAINT Payments_Status_CK CHECK (PaymentStatus IN ('Pending', 'Paid', 'Failed'))
)





-- Insert 5 teachers

INSERT INTO TEACHERS (FirstName, LastName, Email, Phone, HireDate)
VALUES
('Ahmed', 'Ali', 'ahmed@school.com', '01010000001', '1-1-2025'),
('Mona', 'Hassan', 'mona@school.com', '01010000002', '2-1-2025'),
('Omar', 'Khaled', 'omar@school.com', '01010000003', '3-1-2025'),
('Sara', 'Mohamed', 'sara@school.com', '01010000004', '4-1-2025'),
('Youssef', 'Samir', 'youssef@school.com', '01010000005', '5-1-2025');


INSERT INTO LANGUAGES (LanguageName, Description)
VALUES
('English', 'English language courses'),
('French', 'French language courses'),
('German', 'German language courses');

INSERT INTO STUDENTS (FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
('Ali', 'Ahmed', 'ali@gmail.com', '01110000001', '1-1-2000'),
('Mariam', 'Hassan', 'mariam@gmail.com', '01110000002', '2-1-2000'),
('Yara', 'Mohamed', 'yara@gmail.com', '01110000003', '3-1-2000'),
('Adam', 'Khaled', 'adam@gmail.com', '01110000004', '4-1-2000'),
('Nour', 'Samir', 'nour@gmail.com', '01110000005', '5-1-2000'),
('Hana', 'Tarek', 'hana@gmail.com', '01110000006', '6-1-2000'),
('Ziad', 'Omar', 'ziad@gmail.com', '01110000007', '7-1-2000'),
('Salma', 'Ehab', 'salma@gmail.com', '01110000008', '8-1-2000');


INSERT INTO LEVELS (LanguageID, LevelName, LevelNumber)
VALUES
(1, 'Beginner', 1),
(1, 'Intermediate', 2),
(1, 'Advanced', 3),
(2, 'Beginner', 1),
(3, 'Beginner', 1);


INSERT INTO CLASSES (TeacherID, LevelID, ClassCode, StartDate, EndDate, Price, Capacity)
VALUES
(1, 1, 'ENG-A1-01', '1-1-2026', '1-3-2026', 1500, 15),
(2, 2, 'ENG-A2-01', '1-2-2026', '1-4-2026', 2000, 12),
(3, 3, 'ENG-B1-01', '1-3-2026', '1-5-2026', 2500, 10),
(4, 4, 'FR-A1-01', '1-4-2026', '1-6-2026', 1800, 12),
(4, 2, 'ENG-A2-02', '1-5-2026', '1-7-2026', 2200, 15);


INSERT INTO ENROLLMENTS (StudentID, ClassID, EnrollmentDate, EnrollmentStatus)
VALUES
(1, 1, '1-1-2026', 'Active'),
(1, 2, '1-2-2026', 'Active'),
(2, 2, '1-3-2026', 'Completed'),
(3, 3, '1-4-2026', 'Active'),
(4, 4, '1-5-2026', 'Completed'),
(5, 5, '1-6-2026', 'Active');


INSERT INTO PAYMENTS (EnrollmentID, Amount, PaymentDate, PaymentMethod, PaymentStatus)
VALUES
(1, 1500, '1-1-2026', 'Cash', 'Paid'),
(2, 1000, '1-2-2026', 'Card', 'Paid'),
(3, 2000, '1-3-2026', 'Cash', 'Paid'),
(4, 2500, '1-4-2026', 'Bank Transfer', 'Pending'),
(5, 1800, '1-5-2026', 'Card', 'Paid'),
(6, 2200, '1-6-2026', 'Cash', 'Pending');



--Update 2 rows

UPDATE CLASSES
SET Price = 1700
WHERE ClassCode = 'ENG-A1-01';


UPDATE STUDENTS
SET Phone = '01119999999'
WHERE StudentID = 2;





--Delete 2 rows

DELETE FROM STUDENTS
WHERE StudentID = 7;


DELETE FROM STUDENTS
WHERE StudentID = 8;






-- Create a copy of STUDENTS

SELECT *
INTO Students_Truncate_Test
FROM STUDENTS;

-- Remove all records from the copy

TRUNCATE TABLE Students_Truncate_Test;

-- Remove the temporary table

DROP TABLE Students_Truncate_Test;





--select and sub_queries

SELECT C.ClassCode AS [Class Code] , C.Price AS [Course Price] , C.Capacity AS [Maximum Students]
FROM CLASSES AS C
WHERE C.Price BETWEEN 1500 AND 2500    AND C.Capacity >= 10
ORDER BY C.Price DESC;



SELECT S.StudentID AS [Student ID] , S.FirstName AS [First Name] , S.LastName AS [Last Name] , S.Email AS [Email Address]
FROM STUDENTS AS S
WHERE S.FirstName LIKE 'A%' OR S.LastName LIKE 'S%'
ORDER BY S.FirstName ASC;



SELECT C.ClassCode AS [Class Code] , C.Price AS [Price] , C.StartDate AS [Starting Date]
FROM CLASSES AS C
WHERE C.LevelID IN (SELECT L.LevelID FROM LEVELS AS L WHERE L.LevelNumber IN (2, 3))
ORDER BY C.StartDate DESC;






--Joins

--Display every class with its teacher's name.
SELECT C.ClassCode , T.FirstName , T.LastName
FROM CLASSES AS C
INNER JOIN TEACHERS AS T
ON C.TeacherID = T.TeacherID;


--Display all students, including students who haven't joined any class.
SELECT S.StudentID , S.FirstName , S.LastName , E.EnrollmentID , E.EnrollmentStatus
FROM STUDENTS AS S
LEFT JOIN ENROLLMENTS AS E
ON S.StudentID = E.StudentID;


--Display all language levels, including levels without classes.
SELECT L.LevelName , L.LevelNumber , C.ClassCode
FROM CLASSES AS C
RIGHT JOIN LEVELS AS L
ON C.LevelID = L.LevelID;



--Display all teachers and classes, including teachers who don't teach a class.
SELECT T.TeacherID , T.FirstName , T.LastName , C.ClassCode
FROM TEACHERS AS T
FULL OUTER JOIN CLASSES AS C
ON T.TeacherID = C.TeacherID;




--Aggregation and Grouping


SELECT COUNT(*) AS TotalPayments FROM PAYMENTS;



SELECT SUM(Amount) AS TotalAmount FROM PAYMENTS;



SELECT AVG(Amount) AS AveragePayment FROM PAYMENTS;



SELECT MAX(Amount) AS HighestPayment FROM PAYMENTS;



SELECT MIN(Amount) AS LowestPayment FROM PAYMENTS;




--Calculate the number and total amount of payments for each payment method, showing only methods with at least two payments
SELECT PaymentMethod , COUNT(*) AS NumberOfPayments , SUM(Amount) AS TotalAmount , AVG(Amount) AS AverageAmount
FROM PAYMENTS
GROUP BY PaymentMethod
HAVING COUNT(*) >= 2;







--View

CREATE VIEW StudentInformation_vw AS
SELECT StudentID , FirstName , LastName , Email , Phone FROM STUDENTS;
GO

SELECT *
FROM StudentInformation_vw;





CREATE VIEW ClassInformation_vw AS
SELECT C.ClassID , C.ClassCode , T.FirstName + ' ' + T.LastName AS TeacherName ,
       L.LanguageName , LV.LevelName, C.Price, C.Capacity
FROM CLASSES AS C
INNER JOIN TEACHERS AS T
ON C.TeacherID = T.TeacherID
INNER JOIN LEVELS AS LV
ON C.LevelID = LV.LevelID
INNER JOIN LANGUAGES AS L
ON LV.LanguageID = L.LanguageID;
GO

SELECT * FROM ClassInformation_vw;



DROP VIEW StudentInformation_vw;
