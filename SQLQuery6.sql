-- USE master

-- CREATE DATABASE Hospital

-- USE Hospital

-- DROP DATABASE Hospital

/* 
CREATE TABLE Patients
(
	PatientID INT PRIMARY KEY,
	FirstName VARCHAR(50),
	LastName VARCHAR(50),
	Age INT,
	Department VARCHAR(50),
	AdmissionDate DATE,
	DischargeDate DATE,
	Disease VARCHAR(100),
	Doctor VARCHAR(50),
	MobileOperator VARCHAR(50)
)


INSERT INTO Patients(PatientID,FirstName, LastName, Age, Department, AdmissionDate, DischargeDate, Disease, Doctor, MobileOperator) VALUES
(1,'Mike','Jackson', 40, 'Oncology', '2023-04-04',null,'Cancer','Dr. Micheal', 'Burg'),
(2,'Ellie','Mary', 19, 'Pediatrics', '2025-10-14',null,'Growth problem','Dr. Mary', 'Burgir'),
(3,'Milton','PJack', 20, 'Surgery', '2020-02-15','2020-09-26','Collapsed lung','Dr. John', 'Burgir'),
(4,'Alex','Willson', 30, 'Surgery', '2022-03-04','2022-05-14','Kidney Failure','Dr. John', 'Burg'),
(5,'Jake','Davis', 25, 'Intensive Care Unit', '2023-04-04','2026-09-12','PTSD','Dr. William', 'Burg'),
(6,'John','Brown', 28, 'Orthopaedics', '2026-04-04',null,'Bone trauma','Dr. Taylor', 'Burg')

-- # 1
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (DischargeDate IS NULL)
-- # 2
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (Department = 'Surgery')
-- # 3
SELECT DISTINCT [Department] FROM Patients
-- # 4
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (DATEADD(MONTH,-1,GETDATE()) > AdmissionDate) ORDER BY AdmissionDate
-- # 5
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (DATEADD(MONTH,-1,GETDATE()) < AdmissionDate)
-- # 6
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE ('2025-10-01' <= AdmissionDate AND AdmissionDate < '2026-01-01')
-- # 7
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients ORDER BY (DATEDIFF(day,AdmissionDate,GETDATE()))
-- # 8
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (Department = 'Oncology' OR Department = 'Pediatrics' OR Department = 'Orthopaedics')
-- # 9
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (LastName LIKE 'P%')
-- # 10
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (Doctor = 'Dr. John' AND Disease = 'Collapsed lung')
-- # 11
SELECT [PatientID],[FirstName],[LastName],[Age],[Department],[AdmissionDate],[DischargeDate],[Disease],[Doctor],[MobileOperator] FROM Patients WHERE (MobileOperator = 'Burg')
-- # 12
EXEC sp_rename '[Patients].[Disease]', 'Condition', 'COLUMN';
-- # 13
DELETE FROM Patients WHERE (DATEDIFF(MONTH,[AdmissionDate],GETDATE()) > 6)

SELECT * FROM Patients

DROP TABLE Patients
*/

-- CREATE DATABASE University

-- USE University

-- DROP DATABASE University

CREATE TABLE Faculties
(
	[Id] INT PRIMARY KEY,
	[Dean] NVARCHAR(50) NOT NULL, -- pointer to teacher?
	[Name] NVARCHAR(50) NOT NULL
)

CREATE TABLE Departments
(
	[Id] INT PRIMARY KEY,
	[Financing] NVARCHAR(50)NOT NULL,
	[Name] NVARCHAR(50) NOT NULL
)

CREATE TABLE Groups
(
	[Id] INT PRIMARY KEY,
	[Name] NVARCHAR(50) NOT NULL,
	[Rating] INT NOT NULL CHECK (100 >= RATING AND RATING >= 0),
	[Year] INT NOT NULL,
)

CREATE TABLE Teachers
(
	[Id] INT PRIMARY KEY,
	[EmploymentDate] DATE NOT NULL DEFAULT (GETDATE()),
	[IsAssistant] BIT NOT NULL,
	[IsProfessor] BIT NOT NULL,
	[Name] NVARCHAR(50) NOT NULL,
	[Position] NVARCHAR(50) NOT NULL,
	[Premium] Decimal NOT NULL,
	[Salary] Decimal NOT NULL,
	[Surname] NVARCHAR(50) NOT NULL
)

DROP TABLE Faculties
DROP TABLE Departments
DROP TABLE Groups
DROP TABLE Teachers

INSERT INTO Faculties ([Id], [Dean], [Name]) VALUES 
(1, 'Mr. Mike', 'IT'),
(2, 'Ms. Ellie', 'English'),
(3, 'Mr. Donald', 'Mathematics'),
(4, 'Mr. Hawk', 'Physics'),
(5, 'Mr. Maverick', 'Geography')
INSERT INTO Departments ([Id], [Financing],[Name]) VALUES
(1, 10000, 'Mental Health'),
(2, 9500, 'Social'),
(3, 30000, 'Education'),
(4, 12000, 'Technology'),
(5, 15000, 'Security')
INSERT INTO Groups ([Id], [Name], [Rating], [Year]) VALUES 
(1, '10-B', 45, 2018),
(2, '11-C', 60, 2018),
(3, '9-A', 70, 2018),
(4, '8-C', 80, 2018),
(5, '12-A', 50, 2018)
INSERT INTO Teachers ([Id], [EmploymentDate], [IsAssistant], [IsProfessor], [Name], [Position], [Premium], [Salary], [Surname]) VALUES
(1, '2001-10-04',0,1,'Mike','Teacher', 1075, 2500, 'Willson'),
(2, '1999-10-04',1,0,'Mary','Secretary', 2500, 3500, 'Everett'),
(3, '1998-10-04',0,0,'Lee ','Guard', 500, 1500, 'Hanson'),
(4, '1994-10-04',1,0,'Gerald','Director', 1100, 10000, 'Hopkins'),
(5, '2002-10-04',0,1,'Stella ','Teacher', 1050, 2750, 'Morse'),
(6, '1993-10-04',0,1,'Ashton','Teacher', 1100, 2250, 'Huff')
-- # 1
SELECT [Name],[Financing],[Id] FROM Departments
-- # 2
SELECT [Name] AS [Group Name],[Rating] AS [Group Rating] FROM [Groups]
-- # 3
SELECT [Surname], (CAST(CAST((([Premium] / [Salary]) * 100) AS decimal(10,0)) AS CHAR)  + '%') AS [Rate],
(CAST(CAST((([Premium] / ([Salary] + [Premium])) * 100) AS DECIMAL(10,0)) AS CHAR) + '%') AS [Rate 2] FROM Teachers
-- # 4
SELECT ('The dean of faculty ' + [Name] + ' is ' + [Dean]) FROM Faculties
-- # 5
SELECT [Surname] FROM Teachers WHERE ([IsProfessor] = 1 AND [Premium] > 1050)
-- # 6
SELECT [Name] FROM Departments Where ([Financing] < 11000 OR [Financing] > 25000)
-- # 7
SELECT [Name] FROM Faculties Where ([Name] != 'IT')
-- # 8
SELECT [Surname], [Position] FROM Teachers WHERE ([IsProfessor] = 1)
-- # 9
SELECT [Surname], [Position], [Premium], ([Salary] - [Premium]) AS [EXTRA] FROM Teachers WHERE ([Salary] - [Premium] > 1600 AND [Salary] - [Premium] < 5500)
-- # 10
SELECT [Surname], [Premium] FROM Teachers WHERE ([IsAssistant] = 1)
-- # 11
SELECT [Surname], [Position] FROM Teachers WHERE ([EmploymentDate] < '2000-01-01')
-- # 12
SELECT TOP(3) [Name] FROM Departments ORDER BY [Name]
-- # 13
SELECT [Surname], [Position], [Premium], ([Salary] - [Premium]) AS [EXTRA] FROM Teachers WHERE ([IsAssistant] = 1 AND [Salary] - [Premium] < 1200)
-- # 14
SELECT [Name] FROM Groups Where ([Rating] > 30 AND [Rating] < 70)
-- # 15
SELECT [Surname], [Position], [Premium], ([Salary] - [Premium]) AS [EXTRA] FROM Teachers WHERE ([IsAssistant] = 1 AND ([Premium] < 5500 OR [Salary] < 2000))