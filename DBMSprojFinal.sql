CREATE DATABASE UniversityDatabaseManagementSystem;
GO

USE UniversityDatabaseManagementSystem;
GO

CREATE TABLE Person (
    Person_ID INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Address VARCHAR(255),
    CONSTRAINT CHK_Gender
        CHECK (Gender IN ('Male', 'Female', 'Other'))
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Enrollment_Date DATE NOT NULL,
    GPA DECIMAL(3,2),
    CONSTRAINT FK_Student_Person
        FOREIGN KEY (Student_ID) REFERENCES Person(Person_ID),
    CONSTRAINT CHK_GPA
        CHECK (GPA >= 0.0 AND GPA <= 4.0)
);

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Hire_Date DATE NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Faculty_Person
        FOREIGN KEY (Faculty_ID) REFERENCES Person(Person_ID),
    CONSTRAINT CHK_Salary
        CHECK (Salary >= 0)
);

CREATE TABLE Undergraduate_Student (
    UG_Student_ID INT PRIMARY KEY,
    Intermediate_College VARCHAR(100) NOT NULL,
    FSc_Percentage DECIMAL(5,2),
    Entry_Test_Score INT,
    CONSTRAINT FK_UG_Student
        FOREIGN KEY (UG_Student_ID) REFERENCES Student(Student_ID),
    CONSTRAINT CHK_FSc_Percentage
        CHECK (FSc_Percentage >= 0 AND FSc_Percentage <= 100),
    CONSTRAINT CHK_Entry_Test_Score
        CHECK (Entry_Test_Score >= 0 AND Entry_Test_Score <= 100)
);

CREATE TABLE Graduate_Student (
    Grad_Student_ID INT PRIMARY KEY,
    Thesis_Topic VARCHAR(255),
    Supervisor_Faculty_ID INT NOT NULL,
    CONSTRAINT FK_Grad_Student
        FOREIGN KEY (Grad_Student_ID) REFERENCES Student(Student_ID),
    CONSTRAINT FK_Graduate_Supervisor
        FOREIGN KEY (Supervisor_Faculty_ID) REFERENCES Faculty(Faculty_ID)
);

CREATE TABLE Full_Time_Faculty (
    FT_Faculty_ID INT PRIMARY KEY,
    Tenure_Status VARCHAR(50),
    CONSTRAINT FK_FT_Faculty
        FOREIGN KEY (FT_Faculty_ID) REFERENCES Faculty(Faculty_ID)
);

CREATE TABLE Visiting_Faculty (
    Vis_Faculty_ID INT PRIMARY KEY,
    Home_University VARCHAR(100),
    CONSTRAINT FK_Vis_Faculty
        FOREIGN KEY (Vis_Faculty_ID) REFERENCES Faculty(Faculty_ID)
);

CREATE TABLE Account (
    Account_ID INT PRIMARY KEY,
    Account_Number VARCHAR(50) UNIQUE NOT NULL,
    Balance DECIMAL(12,2) NOT NULL,
    CONSTRAINT CHK_Balance CHECK (Balance >= 0)
);

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) UNIQUE NOT NULL,
    Budget DECIMAL(12,2) NOT NULL,
    Account_ID INT NOT NULL UNIQUE,
    Head_Faculty_ID INT NOT NULL UNIQUE,
    CONSTRAINT FK_Dept_Account
        FOREIGN KEY (Account_ID) REFERENCES Account(Account_ID),
    CONSTRAINT FK_Dept_Head
        FOREIGN KEY (Head_Faculty_ID) REFERENCES Faculty(Faculty_ID),
    CONSTRAINT CHK_Budget CHECK (Budget >= 0)
);

CREATE TABLE Degree_Program (
    Program_ID INT PRIMARY KEY,
    Program_Name VARCHAR(100) NOT NULL,
    Degree_Type VARCHAR(50) NOT NULL,
    Dept_ID INT NOT NULL,
    CONSTRAINT FK_Program_Dept
        FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID),
    CONSTRAINT CHK_Degree_Type
        CHECK (Degree_Type IN ('Undergraduate', 'Graduate'))
);

CREATE TABLE Classroom (
    Room_ID INT PRIMARY KEY,
    Building_Name VARCHAR(100) NOT NULL,
    Capacity INT NOT NULL,
    CONSTRAINT CHK_Capacity CHECK (Capacity > 0)
);

CREATE TABLE Semester (
    Semester_ID INT PRIMARY KEY,
    Semester_Name VARCHAR(50) NOT NULL,
    Start_Date DATE NOT NULL
);

CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Code VARCHAR(20) UNIQUE NOT NULL,
    Title VARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    Dept_ID INT NOT NULL,
    CONSTRAINT FK_Course_Dept
        FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID),
    CONSTRAINT CHK_Credits CHECK (Credits > 0)
);

CREATE TABLE Course_Section (
    Section_ID INT PRIMARY KEY,
    Course_ID INT NOT NULL,
    Semester_ID INT NOT NULL,
    Section_Number VARCHAR(10) NOT NULL,

    CONSTRAINT FK_Section_Course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID),

    CONSTRAINT FK_Section_Semester
        FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID),

    CONSTRAINT UQ_Course_Section
        UNIQUE (Course_ID, Semester_ID, Section_Number)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Section_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL,

    CONSTRAINT FK_Enroll_Student
        FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),

    CONSTRAINT FK_Enroll_Section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID),

    CONSTRAINT UQ_Student_Section
        UNIQUE (Student_ID, Section_ID)
);

CREATE TABLE Teaching_Assignment (
    Assignment_ID INT PRIMARY KEY,
    Faculty_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Semester_ID INT NOT NULL,

    CONSTRAINT FK_Assign_Faculty
        FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID),

    CONSTRAINT FK_Assign_Course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID),

    CONSTRAINT FK_Assign_Semester
        FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID),

    CONSTRAINT UQ_Faculty_Course_Sem
        UNIQUE (Faculty_ID, Course_ID, Semester_ID)
);


CREATE TABLE Exam_Type (
    Type_ID INT PRIMARY KEY,
    Type_Name VARCHAR(50) NOT NULL UNIQUE,
    Weight_Percentage DECIMAL(5,2) NOT NULL,

    CONSTRAINT CHK_Weight
        CHECK (Weight_Percentage >= 0 AND Weight_Percentage <= 100)
);

CREATE TABLE Examination (
    Exam_ID INT PRIMARY KEY,
    Exam_Date DATE NOT NULL,
    Semester_ID INT NOT NULL,
    Type_ID INT NOT NULL,

    CONSTRAINT FK_Exam_Semester
        FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID),

    CONSTRAINT FK_Exam_Type
        FOREIGN KEY (Type_ID) REFERENCES Exam_Type(Type_ID)
);

CREATE TABLE Grade_Scale (
    Grade VARCHAR(3) PRIMARY KEY,
    Grade_Points DECIMAL(3,2) NOT NULL,

    CONSTRAINT CHK_GradeScale_Points
        CHECK (Grade_Points >= 0.0 AND Grade_Points <= 4.0)
);

CREATE TABLE Result (
    Result_ID INT PRIMARY KEY,
    Exam_ID INT NOT NULL,
    Enrollment_ID INT NOT NULL,
    Score DECIMAL(5,2),
    Grade VARCHAR(3) NULL,

    CONSTRAINT FK_Result_Exam
        FOREIGN KEY (Exam_ID) REFERENCES Examination(Exam_ID),

    CONSTRAINT FK_Result_Enrollment
        FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID),

    CONSTRAINT FK_Result_Grade
        FOREIGN KEY (Grade) REFERENCES Grade_Scale(Grade),

    CONSTRAINT UQ_Exam_Enrollment
        UNIQUE (Exam_ID, Enrollment_ID),

    CONSTRAINT CHK_Score
        CHECK (Score >= 0 AND Score <= 100)
);

CREATE TABLE Academic_Report (
    Report_ID INT PRIMARY KEY,
    Result_ID INT NOT NULL,
    Report_Date DATE NOT NULL,
    Comments VARCHAR(255),

    CONSTRAINT FK_Report_Result
        FOREIGN KEY (Result_ID) REFERENCES Result(Result_ID)
);

CREATE TABLE Class_Schedule (
    Schedule_ID INT PRIMARY KEY,
    Room_ID INT NOT NULL,
    Section_ID INT NOT NULL,
    Day_Of_Week VARCHAR(15) NOT NULL,
    Start_Time TIME NOT NULL,

    CONSTRAINT FK_Schedule_Room
        FOREIGN KEY (Room_ID) REFERENCES Classroom(Room_ID),

    CONSTRAINT FK_Schedule_Section
        FOREIGN KEY (Section_ID) REFERENCES Course_Section(Section_ID),

    CONSTRAINT CHK_Day_Of_Week
        CHECK (Day_Of_Week IN (
            'Monday', 'Tuesday', 'Wednesday',
            'Thursday', 'Friday', 'Saturday', 'Sunday'
        ))
);

CREATE TABLE Program_Course (
    Program_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    PRIMARY KEY (Program_ID, Course_ID),

    CONSTRAINT FK_ProgCourse_Program
        FOREIGN KEY (Program_ID) REFERENCES Degree_Program(Program_ID),

    CONSTRAINT FK_ProgCourse_Course
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

CREATE TABLE Transcript (
    Transcript_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Issue_Date DATE NOT NULL,
    Cumulative_GPA DECIMAL(3,2) NOT NULL,

    CONSTRAINT FK_Transcript_Student
        FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),

    CONSTRAINT CHK_CumGPA
        CHECK (Cumulative_GPA >= 0.0 AND Cumulative_GPA <= 4.0)
);

CREATE TABLE Student_History (
    History_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Action_Date DATE NOT NULL,
    Action_Type VARCHAR(100) NOT NULL,

    CONSTRAINT FK_StudHist_Student
        FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
);

CREATE TABLE Faculty_History (
    F_History_ID INT PRIMARY KEY,
    Faculty_ID INT NOT NULL,
    Event_Date DATE NOT NULL,
    Event_Type VARCHAR(100) NOT NULL,

    CONSTRAINT FK_FacHist_Faculty
        FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID)
);
GO

/* ============================================================
   CIRCULAR / LATE FOREIGN KEYS
   ============================================================ */

ALTER TABLE Student
ADD Advisor_Faculty_ID INT NULL,
    Program_ID INT NULL;

ALTER TABLE Faculty
ADD Dept_ID INT NULL;
GO

ALTER TABLE Student
ADD CONSTRAINT FK_Student_Advisor
    FOREIGN KEY (Advisor_Faculty_ID) REFERENCES Faculty(Faculty_ID),

    CONSTRAINT FK_Student_Program
    FOREIGN KEY (Program_ID) REFERENCES Degree_Program(Program_ID);

ALTER TABLE Faculty
ADD CONSTRAINT FK_Faculty_Department
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID);
GO

INSERT INTO Person
(Person_ID, First_Name, Last_Name, DOB, Gender, Address)
VALUES
(1, 'Ali', 'Khan', '2003-01-15', 'Male', 'Islamabad'),
(2, 'Ayesha', 'Ahmed', '2002-05-22', 'Female', 'Rawalpindi'),
(3, 'Bilal', 'Hassan', '2003-08-10', 'Male', 'Lahore'),
(4, 'Fatima', 'Zahra', '2004-02-28', 'Female', 'Karachi'),
(5, 'Usman', 'Ghani', '2002-11-14', 'Male', 'Peshawar'),
(6, 'Zainab', 'Raza', '2003-03-30', 'Female', 'Islamabad'),
(7, 'Omar', 'Farooq', '2002-07-08', 'Male', 'Quetta'),
(8, 'Mariam', 'Siddiqui', '2004-09-19', 'Female', 'Multan'),
(9, 'Hamza', 'Iqbal', '2003-12-01', 'Male', 'Faisalabad'),
(10, 'Sara', 'Khan', '2002-04-25', 'Female', 'Sialkot'),
(11, 'Ahmed', 'Ali', '2003-06-15', 'Male', 'Hyderabad'),
(12, 'Hira', 'Tariq', '2004-01-20', 'Female', 'Islamabad'),
(13, 'Kashif', 'Mahmood', '2002-10-11', 'Male', 'Gujranwala'),
(14, 'Sana', 'Javed', '2003-05-05', 'Female', 'Rawalpindi'),
(15, 'Taha', 'Rizvi', '2004-08-30', 'Male', 'Lahore'),
(16, 'Areeba', 'Nawaz', '2002-03-17', 'Female', 'Karachi'),
(17, 'Daniyal', 'Sheikh', '2003-11-22', 'Male', 'Islamabad'),
(18, 'Iqra', 'Aziz', '2004-04-10', 'Female', 'Peshawar'),
(19, 'Saad', 'Hussain', '2002-09-09', 'Male', 'Quetta'),
(20, 'Mahnoor', 'Baloch', '2003-01-28', 'Female', 'Multan'),
(21, 'Fahad', 'Mustafa', '2004-07-14', 'Male', 'Faisalabad'),
(22, 'Laiba', 'Yousaf', '2002-12-05', 'Female', 'Sialkot'),
(23, 'Zain', 'Ali', '2003-02-18', 'Male', 'Hyderabad'),
(24, 'Noor', 'Fatima', '2004-06-25', 'Female', 'Islamabad'),
(25, 'Haris', 'Rauf', '2002-08-08', 'Male', 'Gujranwala'),
(26, 'Rida', 'Bano', '2003-04-12', 'Female', 'Rawalpindi'),
(27, 'Adeel', 'Akram', '2004-10-30', 'Male', 'Lahore'),
(28, 'Aqsa', 'Amin', '2002-05-19', 'Female', 'Karachi'),
(29, 'Sami', 'Ullah', '2003-09-07', 'Male', 'Islamabad'),
(30, 'Kiran', 'Shah', '2004-03-14', 'Female', 'Peshawar'),
(31, 'Talha', 'Anjum', '2002-11-27', 'Male', 'Quetta'),
(32, 'Ayesha', 'Gul', '2003-07-03', 'Female', 'Multan'),
(33, 'Rayan', 'Malik', '2004-01-16', 'Male', 'Faisalabad'),
(34, 'Muneeb', 'Rehman', '2002-06-09', 'Male', 'Sialkot'),
(35, 'Hina', 'Rabbani', '2003-12-25', 'Female', 'Hyderabad'),
(36, 'Shahzaib', 'Khan', '2004-05-08', 'Male', 'Islamabad'),
(37, 'Nimra', 'Bashir', '2002-02-14', 'Female', 'Gujranwala'),
(38, 'Uzair', 'Ahmed', '2003-10-21', 'Male', 'Rawalpindi'),
(39, 'Aleena', 'Zafar', '2004-08-02', 'Female', 'Lahore'),
(40, 'Fawad', 'Alam', '2002-04-19', 'Male', 'Karachi'),
(41, 'Sadia', 'Imtiaz', '2003-06-11', 'Female', 'Islamabad'),
(42, 'Waleed', 'Raza', '2004-09-28', 'Male', 'Peshawar'),
(43, 'Anum', 'Shabbir', '2002-01-05', 'Female', 'Quetta'),
(44, 'Noman', 'Ijaz', '2003-03-22', 'Male', 'Multan'),
(45, 'Iqra', 'Hassan', '2004-11-17', 'Female', 'Faisalabad'),
(46, 'Sufyan', 'Ali', '2002-07-30', 'Male', 'Sialkot'),
(47, 'Mishal', 'Khalid', '2003-05-14', 'Female', 'Hyderabad'),
(48, 'Zohaib', 'Akhtar', '2004-12-09', 'Male', 'Islamabad'),
(49, 'Mehwish', 'Noor', '2002-08-25', 'Female', 'Gujranwala'),
(50, 'Saif', 'Rehman', '2003-02-06', 'Male', 'Rawalpindi');

INSERT INTO Person
(Person_ID, First_Name, Last_Name, DOB, Gender, Address)
VALUES
(51, 'Dr. Imran', 'Khan', '1975-04-15', 'Male', 'Islamabad'),
(52, 'Dr. Sana', 'Mahmood', '1980-09-30', 'Female', 'Lahore'),
(53, 'Dr. Asif', 'Raza', '1978-11-10', 'Male', 'Karachi'),
(54, 'Dr. Hina', 'Tariq', '1982-02-28', 'Female', 'Islamabad'),
(55, 'Dr. Zafar', 'Iqbal', '1970-05-14', 'Male', 'Rawalpindi'),
(56, 'Dr. Amina', 'Ali', '1985-08-22', 'Female', 'Peshawar'),
(57, 'Dr. Kamran', 'Hassan', '1976-11-10', 'Male', 'Quetta'),
(58, 'Dr. Farah', 'Zahra', '1983-02-28', 'Female', 'Multan'),
(59, 'Dr. Tariq', 'Javed', '1972-07-08', 'Male', 'Faisalabad'),
(60, 'Dr. Saima', 'Nawaz', '1986-09-19', 'Female', 'Sialkot');

INSERT INTO Student
(Student_ID, Enrollment_Date, GPA)
VALUES
(1, '2021-09-01', 3.65), (2, '2021-09-01', 3.85),
(3, '2022-09-01', 3.20), (4, '2022-09-01', 3.90),
(5, '2023-09-01', 3.10), (6, '2023-09-01', 3.75),
(7, '2021-09-01', 2.80), (8, '2022-09-01', 3.55),
(9, '2023-09-01', 3.45), (10, '2021-09-01', 3.95),
(11, '2022-09-01', 3.15), (12, '2023-09-01', 3.60),
(13, '2021-09-01', 2.95), (14, '2022-09-01', 3.70),
(15, '2023-09-01', 3.30), (16, '2021-09-01', 3.85),
(17, '2022-09-01', 3.40), (18, '2023-09-01', 3.25),
(19, '2021-09-01', 3.50), (20, '2022-09-01', 3.80),
(21, '2023-09-01', 3.05), (22, '2021-09-01', 3.65),
(23, '2022-09-01', 3.90), (24, '2023-09-01', 3.35),
(25, '2021-09-01', 2.75), (26, '2022-09-01', 3.45),
(27, '2023-09-01', 3.55), (28, '2021-09-01', 3.70),
(29, '2022-09-01', 3.10), (30, '2023-09-01', 3.85),
(31, '2021-09-01', 3.20), (32, '2022-09-01', 3.60),
(33, '2023-09-01', 2.90), (34, '2021-09-01', 3.40),
(35, '2022-09-01', 3.75), (36, '2023-09-01', 3.95),
(37, '2021-09-01', 3.15), (38, '2022-09-01', 3.50),
(39, '2023-09-01', 3.30), (40, '2021-09-01', 3.80),
(41, '2022-09-01', 3.25), (42, '2023-09-01', 3.65),
(43, '2021-09-01', 3.10), (44, '2022-09-01', 3.45),
(45, '2023-09-01', 3.85), (46, '2021-09-01', 3.35),
(47, '2022-09-01', 3.70), (48, '2023-09-01', 3.20),
(49, '2021-09-01', 3.60), (50, '2022-09-01', 3.55);

INSERT INTO Faculty
(Faculty_ID, Hire_Date, Salary)
VALUES
(51, '2010-08-15', 250000.00),
(52, '2012-01-10', 220000.00),
(53, '2015-09-01', 190000.00),
(54, '2018-03-15', 180000.00),
(55, '2008-06-20', 300000.00),
(56, '2019-11-05', 160000.00),
(57, '2011-04-12', 240000.00),
(58, '2016-08-22', 175000.00),
(59, '2009-10-30', 280000.00),
(60, '2020-02-14', 150000.00);

INSERT INTO Undergraduate_Student
(UG_Student_ID, Intermediate_College, FSc_Percentage, Entry_Test_Score)
VALUES
(1, 'F.G. College', 82.50, 78),
(2, 'Army Public School', 88.00, 85),
(3, 'IMCB', 75.00, 70),
(4, 'Beaconhouse', 91.00, 88),
(5, 'Roots College', 79.50, 74),
(6, 'City School', 85.00, 81),
(7, 'Hira School', 70.00, 65),
(8, 'The Educators', 82.00, 77),
(9, 'Kips College', 87.50, 84),
(10, 'Punjab College', 90.00, 90),
(11, 'Superior College', 74.00, 68),
(12, 'F.G. College', 81.00, 76),
(13, 'Army Public School', 84.00, 80),
(14, 'IMCB', 78.00, 72),
(15, 'Beaconhouse', 86.50, 83),
(16, 'Roots College', 80.00, 75),
(17, 'City School', 89.00, 87),
(18, 'Hira School', 73.50, 67),
(19, 'The Educators', 83.00, 79),
(20, 'Kips College', 80.50, 76),
(21, 'Punjab College', 86.00, 82),
(22, 'Superior College', 77.00, 71),
(23, 'F.G. College', 88.50, 86),
(24, 'Army Public School', 72.00, 66),
(25, 'IMCB', 82.50, 78),
(26, 'Beaconhouse', 79.00, 73),
(27, 'Roots College', 85.50, 81),
(28, 'City School', 76.00, 70),
(29, 'Hira School', 87.00, 84),
(30, 'The Educators', 71.50, 64),
(31, 'Kips College', 82.00, 77),
(32, 'Punjab College', 78.50, 72),
(33, 'Superior College', 84.50, 80),
(34, 'F.G. College', 75.50, 69),
(35, 'Army Public School', 88.00, 85),
(36, 'IMCB', 73.00, 66),
(37, 'Beaconhouse', 81.50, 76),
(38, 'Roots College', 77.50, 71),
(39, 'City School', 83.50, 79),
(40, 'Hira School', 74.50, 68),
(41, 'The Educators', 86.00, 82),
(42, 'Kips College', 71.00, 63),
(43, 'Punjab College', 80.00, 74),
(44, 'Superior College', 76.50, 70),
(45, 'F.G. College', 84.00, 80);

INSERT INTO Full_Time_Faculty
(FT_Faculty_ID, Tenure_Status)
VALUES
(51, 'Tenured'), (52, 'Tenured'),
(53, 'On Track'), (54, 'On Track'),
(55, 'Tenured'), (56, 'On Track'),
(57, 'Tenured'), (58, 'On Track');

INSERT INTO Visiting_Faculty
(Vis_Faculty_ID, Home_University)
VALUES
(59, 'National University'),
(60, 'Lahore University');

INSERT INTO Graduate_Student
(Grad_Student_ID, Thesis_Topic, Supervisor_Faculty_ID)
VALUES
(46, 'Machine Learning Applications', 55),
(47, 'Database Optimization', 56),
(48, 'Artificial Intelligence', 57),
(49, 'Network Security', 58),
(50, 'Software Engineering Practices', 59);

INSERT INTO Account
(Account_ID, Account_Number, Balance)
VALUES
(101, 'BU-ACC-1001', 15000000.00),
(102, 'BU-ACC-1002', 8000000.00),
(103, 'BU-ACC-1003', 6000000.00),
(104, 'BU-ACC-1004', 5000000.00);

INSERT INTO Department
(Dept_ID, Dept_Name, Budget, Account_ID, Head_Faculty_ID)
VALUES
(10, 'Computer Science', 7000000.00, 101, 51),
(20, 'Artificial Intelligence', 4000000.00, 102, 52),
(30, 'Information Technology', 3000000.00, 103, 53),
(40, 'Software Engineering', 2000000.00, 104, 54);

INSERT INTO Degree_Program
(Program_ID, Program_Name, Degree_Type, Dept_ID)
VALUES
(1, 'BS Computer Science', 'Undergraduate', 10),
(2, 'BS Artificial Intelligence', 'Undergraduate', 20),
(3, 'BS Information Technology', 'Undergraduate', 30),
(4, 'BS Software Engineering', 'Undergraduate', 40),
(5, 'MS Computer Science', 'Graduate', 10);

INSERT INTO Classroom
(Room_ID, Building_Name, Capacity)
VALUES
(1, 'Main Academic Block', 80),
(2, 'CS Block', 60),
(3, 'AI & Robotics Lab', 40),
(4, 'IT Block', 50),
(5, 'SE Block', 45);

INSERT INTO Semester
(Semester_ID, Semester_Name, Start_Date)
VALUES
(1, 'Spring 2025', '2025-02-03'),
(2, 'Fall 2025',   '2025-09-01'),
(3, 'Spring 2026', '2026-02-02'),
(4, 'Fall 2026',   '2026-09-07');

INSERT INTO Courses
(Course_ID, Course_Code, Title, Credits, Dept_ID)
VALUES
(1, 'CS-101', 'Intro to Programming', 3, 10),
(2, 'CS-201', 'Database Systems', 3, 10),
(3, 'AI-201', 'Fundamentals of AI', 3, 20),
(4, 'IT-105', 'Web Technologies', 3, 30),
(5, 'SE-201', 'Software Design', 3, 40),
(6, 'CS-301', 'Operating Systems', 3, 10),
(7, 'AI-301', 'Machine Learning', 3, 20),
(8, 'IT-201', 'Network Security', 3, 30),
(9, 'SE-301', 'Agile Methodology', 3, 40),
(10, 'MGT-101', 'Principles of Management', 3, 10);

INSERT INTO Course_Section
(Section_ID, Course_ID, Semester_ID, Section_Number)
VALUES
(1, 1, 1, 'A'),
(2, 2, 1, 'A'),
(3, 3, 1, 'A'),
(4, 4, 1, 'A'),
(5, 5, 1, 'A'),
(6, 6, 2, 'A'),
(7, 7, 2, 'A'),
(8, 8, 2, 'A'),
(9, 9, 2, 'A'),
(10, 10, 2, 'A'),
(11, 1, 3, 'A'),
(12, 2, 3, 'A'),
(13, 3, 3, 'A'),
(14, 4, 4, 'A'),
(15, 5, 4, 'A'),
(16, 6, 4, 'A');

INSERT INTO Course_Section
(Section_ID, Course_ID, Semester_ID, Section_Number)
VALUES

(17, 1, 1, 'B'),
(18, 6, 2, 'B'),

(19, 2, 3, 'B'),
(20, 4, 4, 'B');

INSERT INTO Enrollment
(Enrollment_ID, Student_ID, Section_ID, Enrollment_Date)
VALUES
(1, 1, 1, '2025-01-27'), (2, 2, 2, '2025-01-27'),
(3, 3, 3, '2025-01-28'), (4, 4, 4, '2025-01-28'),
(5, 5, 5, '2025-01-29'), (6, 6, 1, '2025-01-29'),
(7, 7, 2, '2025-01-30'), (8, 8, 3, '2025-01-30'),
(9, 9, 4, '2025-01-31'), (10, 10, 5, '2025-01-31'),
(11, 1, 6, '2025-08-25'), (12, 2, 7, '2025-08-25'),
(13, 3, 8, '2025-08-26'), (14, 4, 9, '2025-08-26'),
(15, 5, 10, '2025-08-27'), (16, 6, 6, '2025-08-27'),
(17, 7, 7, '2025-08-28'), (18, 8, 8, '2025-08-28'),
(19, 9, 9, '2025-08-29'), (20, 10, 10, '2025-08-29'),
(21, 1, 11, '2026-01-26'), (22, 2, 12, '2026-01-26'),
(23, 3, 13, '2026-01-27'), (24, 4, 11, '2026-01-27'),
(25, 5, 12, '2026-01-28'), (26, 6, 13, '2026-01-28'),
(27, 7, 11, '2026-01-29'), (28, 8, 12, '2026-01-29'),
(29, 9, 13, '2026-01-30'), (30, 10, 11, '2026-01-30'),
(31, 1, 14, '2026-08-31'), (32, 2, 15, '2026-08-31'),
(33, 3, 16, '2026-09-01'), (34, 4, 14, '2026-09-01'),
(35, 5, 15, '2026-09-02'), (36, 6, 16, '2026-09-02'),
(37, 7, 14, '2026-09-03'), (38, 8, 15, '2026-09-03'),
(39, 9, 16, '2026-09-04'), (40, 10, 14, '2026-09-04');

INSERT INTO Enrollment
(Enrollment_ID, Student_ID, Section_ID, Enrollment_Date)
VALUES
(41, 11, 17, '2025-01-27'),
(42, 12, 17, '2025-01-28'),
(43, 13, 18, '2025-08-25'),
(44, 14, 18, '2025-08-26'),
(45, 15, 19, '2026-01-26'),
(46, 16, 19, '2026-01-27'),
(47, 17, 20, '2026-08-31'),
(48, 18, 20, '2026-09-01');

INSERT INTO Teaching_Assignment
(Assignment_ID, Faculty_ID, Course_ID, Semester_ID)
VALUES
(1, 51, 1, 1),
(2, 55, 2, 1),
(3, 52, 3, 1),
(4, 53, 4, 1),
(5, 54, 5, 1),
(6, 51, 6, 2),
(7, 56, 7, 2),
(8, 58, 8, 2),
(9, 60, 9, 2),
(10, 55, 10, 2);

INSERT INTO Exam_Type
(Type_ID, Type_Name, Weight_Percentage)
VALUES
(1, 'Midterm', 40.00),
(2, 'Final',   60.00);

INSERT INTO Examination
(Exam_ID, Exam_Date, Semester_ID, Type_ID)
VALUES
(1, '2025-03-15', 1, 1),
(2, '2025-05-20', 1, 2),
(3, '2025-10-18', 2, 1),
(4, '2025-12-22', 2, 2),
(5, '2026-03-14', 3, 1),
(6, '2026-05-19', 3, 2),
(7, '2026-10-17', 4, 1),
(8, '2026-12-21', 4, 2);

INSERT INTO Grade_Scale
(Grade, Grade_Points)
VALUES
('A',  4.00),
('A-', 3.70),
('B+', 3.30),
('B',  3.00),
('B-', 2.70),
('C+', 2.30),
('C',  2.00),
('C-', 1.70),
('D+', 1.30),
('D',  1.00),
('F',  0.00);

INSERT INTO Result
(Result_ID, Exam_ID, Enrollment_ID, Score, Grade)
VALUES
(1, 1, 1, 85.0, 'A-'), (2, 1, 2, 78.0, 'B'),
(3, 1, 3, 92.0, 'A'),  (4, 1, 4, 65.0, 'C+'),
(5, 1, 5, 88.0, 'A-'), (6, 1, 6, 72.0, 'B-'),
(7, 1, 7, 55.0, 'C-'), (8, 1, 8, 80.0, 'B+'),
(9, 1, 9, 75.0, 'B'),  (10, 1, 10, 95.0, 'A'),
(11, 2, 1, 88.0, 'A-'), (12, 2, 2, 82.0, 'B+'),
(13, 2, 3, 95.0, 'A'),  (14, 2, 4, 70.0, 'B-'),
(15, 2, 5, 91.0, 'A'),  (16, 2, 6, 76.0, 'B'),
(17, 2, 7, 60.0, 'C'),  (18, 2, 8, 85.0, 'A-'),
(19, 2, 9, 80.0, 'B+'), (20, 2, 10, 98.0, 'A'),
(21, 3, 11, 82.0, 'B+'), (22, 3, 12, 75.0, 'B'),
(23, 3, 13, 90.0, 'A'),  (24, 3, 14, 68.0, 'C+'),
(25, 3, 15, 85.0, 'A-'), (26, 3, 16, 78.0, 'B'),
(27, 3, 17, 58.0, 'C-'), (28, 3, 18, 83.0, 'B+'),
(29, 3, 19, 72.0, 'B-'), (30, 3, 20, 94.0, 'A'),
(31, 4, 11, 86.0, 'A-'), (32, 4, 12, 80.0, 'B+'),
(33, 4, 13, 93.0, 'A'),  (34, 4, 14, 72.0, 'B-'),
(35, 4, 15, 89.0, 'A-'), (36, 4, 16, 81.0, 'B+'),
(37, 4, 17, 62.0, 'C'),  (38, 4, 18, 86.0, 'A-'),
(39, 4, 19, 77.0, 'B'),  (40, 4, 20, 96.0, 'A'),
(41, 5, 21, 88.0, 'A-'), (42, 5, 22, 74.0, 'B-'),
(43, 5, 23, 91.0, 'A'),  (44, 5, 24, 66.0, 'C+'),
(45, 5, 25, 84.0, 'B+'), (46, 5, 26, 79.0, 'B'),
(47, 5, 27, 56.0, 'C-'), (48, 5, 28, 82.0, 'B+'),
(49, 5, 29, 73.0, 'B-'), (50, 5, 30, 90.0, 'A'),
(51, 6, 21, 90.0, 'A'),  (52, 6, 22, 78.0, 'B'),
(53, 6, 23, 94.0, 'A'),  (54, 6, 24, 70.0, 'B-'),
(55, 6, 25, 88.0, 'A-'), (56, 6, 26, 83.0, 'B+'),
(57, 6, 27, 60.0, 'C'),  (58, 6, 28, 87.0, 'A-'),
(59, 6, 29, 79.0, 'B'),  (60, 6, 30, 93.0, 'A'),
(61, 7, 31, 80.0, 'B+'), (62, 7, 32, 72.0, 'B-'),
(63, 7, 33, 87.0, 'A-'), (64, 7, 34, 64.0, 'C+'),
(65, 7, 35, 83.0, 'B+'), (66, 7, 36, 76.0, 'B'),
(67, 7, 37, 53.0, 'C-'), (68, 7, 38, 81.0, 'B+'),
(69, 7, 39, 70.0, 'B-'), (70, 7, 40, 88.0, 'A-'),
(71, 8, 31, 84.0, 'B+'), (72, 8, 32, 76.0, 'B'),
(73, 8, 33, 90.0, 'A'),  (74, 8, 34, 68.0, 'C+'),
(75, 8, 35, 86.0, 'A-'), (76, 8, 36, 80.0, 'B+'),
(77, 8, 37, 58.0, 'C-'), (78, 8, 38, 84.0, 'B+'),
(79, 8, 39, 73.0, 'B-'), (80, 8, 40, 91.0, 'A');

INSERT INTO Result
(Result_ID, Exam_ID, Enrollment_ID, Score, Grade)
VALUES
(81, 1, 41, 84.0, 'B+'),
(82, 1, 42, 77.0, 'B'),
(83, 2, 41, 87.0, 'A-'),
(84, 2, 42, 81.0, 'B+'),
(85, 3, 43, 79.0, 'B'),
(86, 3, 44, 71.0, 'B-'),
(87, 4, 43, 83.0, 'B+'),
(88, 4, 44, 75.0, 'B'),
(89, 5, 45, 88.0, 'A-'),
(90, 5, 46, 74.0, 'B-'),
(91, 6, 45, 90.0, 'A'),
(92, 6, 46, 78.0, 'B'),
(93, 7, 47, 82.0, 'B+'),
(94, 7, 48, 69.0, 'C+'),
(95, 8, 47, 85.0, 'A-'),
(96, 8, 48, 73.0, 'B-');

INSERT INTO Class_Schedule
(Schedule_ID, Room_ID, Section_ID, Day_Of_Week, Start_Time)
VALUES
(1, 1, 1, 'Monday', '09:00:00'),
(2, 2, 2, 'Tuesday', '11:00:00'),
(3, 3, 3, 'Wednesday', '14:00:00'),
(4, 4, 4, 'Thursday', '08:00:00'),
(5, 5, 5, 'Friday', '10:00:00'),
(6, 1, 6, 'Monday', '13:00:00'),
(7, 2, 7, 'Tuesday', '15:00:00'),
(8, 3, 8, 'Wednesday', '09:00:00'),
(9, 4, 9, 'Thursday', '11:00:00'),
(10, 5, 10, 'Friday', '14:00:00');

INSERT INTO Program_Course (Program_ID, Course_ID)
VALUES
(1, 1), (1, 2), (1, 6),
(2, 3), (2, 7),
(3, 4), (3, 8),
(4, 5), (4, 9),
(5, 2), (5, 7);


INSERT INTO Transcript
(Transcript_ID, Student_ID, Issue_Date, Cumulative_GPA)
VALUES
(1, 1, '2026-01-15', 3.65),
(2, 2, '2026-01-15', 3.85),
(3, 3, '2026-01-15', 3.20),
(4, 4, '2026-01-15', 3.90),
(5, 5, '2026-01-15', 3.10);


INSERT INTO Academic_Report
(Report_ID, Result_ID, Report_Date, Comments)
VALUES
(1, 1, '2025-03-25', 'Midterm result recorded'),
(2, 2, '2025-03-25', 'Midterm result recorded'),
(3, 3, '2025-03-25', 'Midterm result recorded'),
(4, 4, '2025-03-25', 'Midterm result recorded'),
(5, 5, '2025-03-25', 'Midterm result recorded');


INSERT INTO Student_History
(History_ID, Student_ID, Action_Date, Action_Type)
VALUES
(1, 1, '2025-01-27', 'Course Registration'),
(2, 2, '2025-01-27', 'Course Registration'),
(3, 3, '2025-01-28', 'Course Registration'),
(4, 4, '2025-01-28', 'Course Registration'),
(5, 5, '2025-01-29', 'Course Registration');

INSERT INTO Faculty_History
(F_History_ID, Faculty_ID, Event_Date, Event_Type)
VALUES
(1, 51, '2023-09-04', 'Assigned as Head of CS Department'),
(2, 52, '2023-09-04', 'Assigned as Head of AI Department'),
(3, 53, '2023-09-04', 'Assigned as Head of IT Department');
GO


UPDATE Faculty
SET Dept_ID = CASE Faculty_ID
    WHEN 51 THEN 10
    WHEN 52 THEN 20
    WHEN 53 THEN 30
    WHEN 54 THEN 40
    WHEN 55 THEN 10
    WHEN 56 THEN 20
    WHEN 57 THEN 20
    WHEN 58 THEN 30
    WHEN 59 THEN 30
    WHEN 60 THEN 40
END;

UPDATE Student
SET Program_ID = CASE
    WHEN Student_ID BETWEEN 1 AND 13 THEN 1
    WHEN Student_ID BETWEEN 14 AND 25 THEN 2
    WHEN Student_ID BETWEEN 26 AND 38 THEN 3
    WHEN Student_ID BETWEEN 39 AND 45 THEN 4
    WHEN Student_ID BETWEEN 46 AND 50 THEN 5
END,
Advisor_Faculty_ID = CASE
    WHEN Student_ID BETWEEN 1 AND 13 THEN 51
    WHEN Student_ID BETWEEN 14 AND 25 THEN 52
    WHEN Student_ID BETWEEN 26 AND 38 THEN 53
    WHEN Student_ID BETWEEN 39 AND 45 THEN 54
    WHEN Student_ID BETWEEN 46 AND 50 THEN 51
END;
GO

ALTER TABLE Faculty
ALTER COLUMN Dept_ID INT NOT NULL;

ALTER TABLE Student
ALTER COLUMN Program_ID INT NOT NULL;
GO


SELECT * FROM Person;
SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Undergraduate_Student;
SELECT * FROM Graduate_Student;
SELECT * FROM Full_Time_Faculty;
SELECT * FROM Visiting_Faculty;
SELECT * FROM Account;
SELECT * FROM Department;
SELECT * FROM Degree_Program;
SELECT * FROM Classroom;
SELECT * FROM Semester;
SELECT * FROM Courses;
SELECT * FROM Course_Section;
SELECT * FROM Enrollment;
SELECT * FROM Teaching_Assignment;
SELECT * FROM Exam_Type;
SELECT * FROM Examination;
SELECT * FROM Grade_Scale;
SELECT * FROM Result;
SELECT * FROM Academic_Report;
SELECT * FROM Class_Schedule;
SELECT * FROM Program_Course;
SELECT * FROM Transcript;
SELECT * FROM Student_History;
SELECT * FROM Faculty_History;

GO


SELECT 
    S.Student_ID, 
    P.First_Name, 
    P.Last_Name, 
    S.GPA
FROM Student S
JOIN Person P ON S.Student_ID = P.Person_ID
ORDER BY S.Student_ID;


SELECT 
    F.Faculty_ID, 
    P.First_Name, 
    P.Last_Name, 
    F.Salary
FROM Faculty F
JOIN Person P ON F.Faculty_ID = P.Person_ID
ORDER BY F.Salary DESC;

SELECT 
    Course_Code, 
    Title, 
    Credits
FROM Courses
WHERE Dept_ID = 10;

SELECT 
    S.Student_ID, 
    P.First_Name, 
    P.Last_Name, 
    S.GPA
FROM Student S
JOIN Person P ON S.Student_ID = P.Person_ID
WHERE S.GPA > 3.5
ORDER BY S.GPA DESC;


SELECT 
    G.Grad_Student_ID, 
    P.First_Name, 
    P.Last_Name, 
    G.Thesis_Topic
FROM Graduate_Student G
JOIN Person P ON G.Grad_Student_ID = P.Person_ID;