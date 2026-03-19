


-- ============================================================
--  CASE STUDY 1 — UNIVERSITY DATABASE
-- ============================================================
DROP DATABASE IF EXISTS CS1_University;
CREATE DATABASE CS1_University CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE CS1_University;

-- ────────────────────────────────────────────────────────────
--  TABLES

-- Department (created first — referenced by Instructor)
CREATE TABLE Department (
    DeptID      INT          NOT NULL AUTO_INCREMENT,
    DeptName    VARCHAR(100) NOT NULL UNIQUE,
    Location    VARCHAR(100),
    -- ManagerEmpID added later (circular FK with Instructor)
    PRIMARY KEY (DeptID)
);

-- Instructor
CREATE TABLE Instructor (
    EmpID       INT           NOT NULL AUTO_INCREMENT,
    FirstName   VARCHAR(50)   NOT NULL,
    LastName    VARCHAR(50)   NOT NULL,
    Title       VARCHAR(50),                    -- e.g. Prof, Dr, Asst. Prof
    Salary      DECIMAL(10,2) CHECK (Salary > 0),
    DeptID      INT           NOT NULL,         -- total participation → NOT NULL
    PRIMARY KEY (EmpID),
    CONSTRAINT fk_inst_dept
        FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Now add ManagerEmpID to Department (resolves circular FK)
ALTER TABLE Department
    ADD COLUMN ManagerEmpID INT,
    ADD CONSTRAINT fk_dept_manager
        FOREIGN KEY (ManagerEmpID) REFERENCES Instructor(EmpID)
        ON DELETE SET NULL ON UPDATE CASCADE;

-- Multivalued attribute: Instructor phones
CREATE TABLE Instructor_Phone (
    EmpID       INT         NOT NULL,
    PhoneNo     VARCHAR(15) NOT NULL,
    PRIMARY KEY (EmpID, PhoneNo),
    CONSTRAINT fk_iphone_emp
        FOREIGN KEY (EmpID) REFERENCES Instructor(EmpID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Course
CREATE TABLE Course (
    CourseCode  VARCHAR(10)  NOT NULL,
    Title       VARCHAR(200) NOT NULL,
    Credits     INT          NOT NULL CHECK (Credits > 0),
    Description TEXT,
    DeptID      INT          NOT NULL,           -- total participation → NOT NULL
    PRIMARY KEY (CourseCode),
    CONSTRAINT fk_course_dept
        FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Section (WEAK ENTITY of Course)
-- Full PK = (CourseCode + SectionNo)
CREATE TABLE Section (
    CourseCode  VARCHAR(10)  NOT NULL,
    SectionNo   INT          NOT NULL,           -- partial key (discriminator)
    Semester    VARCHAR(20)  NOT NULL,           -- e.g. Fall, Spring
    Year        YEAR         NOT NULL,
    TimeSlot    VARCHAR(50),                     -- e.g. Mon/Wed 10:00–11:30
    Room        VARCHAR(50),
    EmpID       INT,                             -- Instructor who teaches this section
    PRIMARY KEY (CourseCode, SectionNo),         -- composite PK (weak entity rule)
    CONSTRAINT fk_section_course
        FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
        ON DELETE CASCADE ON UPDATE CASCADE,     -- CASCADE: weak entity rule
    CONSTRAINT fk_section_instructor
        FOREIGN KEY (EmpID) REFERENCES Instructor(EmpID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Student
CREATE TABLE Student (
    StudentID   INT          NOT NULL AUTO_INCREMENT,
    FirstName   VARCHAR(50)  NOT NULL,
    LastName    VARCHAR(50)  NOT NULL,
    DOB         DATE,
    Gender      CHAR(1)      CHECK (Gender IN ('M','F','O')),
    GPA         DECIMAL(3,2) CHECK (GPA BETWEEN 0.00 AND 10.00),
    PRIMARY KEY (StudentID)
);

-- Multivalued attribute: Student emails
CREATE TABLE Student_Email (
    StudentID   INT          NOT NULL,
    Email       VARCHAR(150) NOT NULL,
    PRIMARY KEY (StudentID, Email),
    CONSTRAINT fk_semail_student
        FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Enrollment — M:N junction (Student ↔ Section)
-- Relationship attributes: Grade
CREATE TABLE Enrollment (
    StudentID   INT         NOT NULL,
    CourseCode  VARCHAR(10) NOT NULL,
    SectionNo   INT         NOT NULL,
    Grade       CHAR(2),                         -- e.g. A, B+, C, F
    EnrollDate  DATE,
    PRIMARY KEY (StudentID, CourseCode, SectionNo),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_section
        FOREIGN KEY (CourseCode, SectionNo) REFERENCES Section(CourseCode, SectionNo)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ────────────────────────────────────────────────────────────
--  SAMPLE DATA
-- ────────────────────────────────────────────────────────────

INSERT INTO Department (DeptName, Location) VALUES
('Computer Science', 'Building A'),
('Mathematics',      'Building B'),
('Physics',          'Building C'),
('Electronics',      'Building D'),
('Management',       'Building E');

INSERT INTO Instructor (FirstName, LastName, Title, Salary, DeptID) VALUES
('Rajesh',   'Sharma',  'Professor',      95000.00, 1),
('Anita',    'Iyer',    'Associate Prof', 82000.00, 2),
('Suresh',   'Nair',    'Dr',             78000.00, 3),
('Priya',    'Kapoor',  'Assistant Prof', 70000.00, 1),
('Mahesh',   'Verma',   'Professor',      91000.00, 4);

-- Update managers in Department
UPDATE Department SET ManagerEmpID = 1 WHERE DeptID = 1;
UPDATE Department SET ManagerEmpID = 2 WHERE DeptID = 2;
UPDATE Department SET ManagerEmpID = 3 WHERE DeptID = 3;
UPDATE Department SET ManagerEmpID = 5 WHERE DeptID = 4;

INSERT INTO Instructor_Phone (EmpID, PhoneNo) VALUES
(1, '9811111111'), (1, '9822222222'),
(2, '9833333333'),
(3, '9844444444'),
(4, '9855555555'), (4, '9866666666'),
(5, '9877777777');

INSERT INTO Course (CourseCode, Title, Credits, Description, DeptID) VALUES
('CS101', 'Introduction to Programming',  4, 'Basics of Python and C',             1),
('CS201', 'Data Structures',              4, 'Arrays, Linked Lists, Trees, Graphs', 1),
('CS301', 'Database Systems',             4, 'ER Diagrams, SQL, Normalization',     1),
('MA101', 'Calculus I',                   3, 'Differential and Integral Calculus',  2),
('PH101', 'Physics I',                    3, 'Mechanics and Thermodynamics',        3);

INSERT INTO Section (CourseCode, SectionNo, Semester, Year, TimeSlot, Room, EmpID) VALUES
('CS101', 1, 'Fall',   2024, 'Mon/Wed 09:00-10:30', 'A101', 1),
('CS101', 2, 'Fall',   2024, 'Tue/Thu 11:00-12:30', 'A102', 4),
('CS201', 1, 'Spring', 2025, 'Mon/Wed 10:00-11:30', 'A201', 1),
('CS301', 1, 'Spring', 2025, 'Tue/Thu 14:00-15:30', 'A301', 4),
('MA101', 1, 'Fall',   2024, 'Mon/Wed/Fri 08:00',   'B101', 2),
('PH101', 1, 'Fall',   2024, 'Tue/Thu 09:00-10:30', 'C101', 3);

INSERT INTO Student (FirstName, LastName, DOB, Gender, GPA) VALUES
('Aryan',   'Shah',    '2003-05-10', 'M', 8.75),
('Sneha',   'Mehta',   '2002-11-22', 'F', 9.20),
('Rohit',   'Kumar',   '2003-01-15', 'M', 7.50),
('Ananya',  'Pillai',  '2002-07-30', 'F', 8.00),
('Siddharth','Joshi',  '2001-09-05', 'M', 6.80),
('Tanya',   'Bose',    '2003-03-18', 'F', 9.50);

INSERT INTO Student_Email (StudentID, Email) VALUES
(1, 'aryan@uni.edu'),   (1, 'aryan.personal@gmail.com'),
(2, 'sneha@uni.edu'),
(3, 'rohit@uni.edu'),   (3, 'rohit.k@gmail.com'),
(4, 'ananya@uni.edu'),
(5, 'siddharth@uni.edu'),
(6, 'tanya@uni.edu');

INSERT INTO Enrollment (StudentID, CourseCode, SectionNo, Grade, EnrollDate) VALUES
(1, 'CS101', 1, 'A',  '2024-07-01'),
(1, 'MA101', 1, 'B+', '2024-07-01'),
(2, 'CS101', 1, 'A+', '2024-07-01'),
(2, 'CS201', 1, 'A',  '2025-01-05'),
(3, 'CS101', 2, 'B',  '2024-07-01'),
(3, 'MA101', 1, 'C+', '2024-07-01'),
(4, 'CS301', 1, 'A',  '2025-01-05'),
(5, 'CS101', 1, 'C',  '2024-07-01'),
(6, 'CS201', 1, 'A+', '2025-01-05'),
(6, 'CS301', 1, 'A',  '2025-01-05');

-- ────────────────────────────────────────────────────────────
--  QUERIES (from Section 13.4)
-- ────────────────────────────────────────────────────────────

-- Q1. All students enrolled in 'Database Systems' (CS301) with their grade
SELECT s.FirstName, s.LastName, e.Grade
FROM Student s
JOIN Enrollment e ON s.StudentID = e.StudentID
WHERE e.CourseCode = 'CS301';

-- Q2. Instructors who teach more than 1 section
SELECT i.FirstName, i.LastName, COUNT(*) AS SectionsCount
FROM Instructor i
JOIN Section sec ON i.EmpID = sec.EmpID
GROUP BY i.EmpID
HAVING COUNT(*) > 1;

-- Q3. Average GPA per department
SELECT d.DeptName, ROUND(AVG(s.GPA), 2) AS AvgGPA
FROM Department d
JOIN Course c ON d.DeptID = c.DeptID
JOIN Enrollment e ON c.CourseCode = e.CourseCode
JOIN Student s ON e.StudentID = s.StudentID
GROUP BY d.DeptID, d.DeptName
ORDER BY AvgGPA DESC;

-- Q4. All courses offered by a department with instructor name
SELECT c.CourseCode, c.Title, d.DeptName,
       CONCAT(i.FirstName, ' ', i.LastName) AS Instructor
FROM Course c
JOIN Department d ON c.DeptID = d.DeptID
JOIN Section sec ON c.CourseCode = sec.CourseCode
JOIN Instructor i ON sec.EmpID = i.EmpID;

-- Q5. Students who are NOT enrolled in any course
SELECT s.* FROM Student s
LEFT JOIN Enrollment e ON s.StudentID = e.StudentID
WHERE e.StudentID IS NULL;

-- Q6. Top 3 students by GPA
SELECT CONCAT(FirstName, ' ', LastName) AS StudentName, GPA
FROM Student
ORDER BY GPA DESC LIMIT 3;

-- Q7. Number of students per course
SELECT c.CourseCode, c.Title, COUNT(e.StudentID) AS TotalStudents
FROM Course c
LEFT JOIN Enrollment e ON c.CourseCode = e.CourseCode
GROUP BY c.CourseCode, c.Title;


-- ============================================================
--  CASE STUDY 2 — HOSPITAL DATABASE
-- ============================================================
DROP DATABASE IF EXISTS CS2_Hospital;
CREATE DATABASE CS2_Hospital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE CS2_Hospital;

-- ────────────────────────────────────────────────────────────
--  TABLES
-- ────────────────────────────────────────────────────────────

-- Ward (created before Nurse due to circular FK)
CREATE TABLE Ward (
    WardID    INT          NOT NULL AUTO_INCREMENT,
    WardName  VARCHAR(100) NOT NULL,
    FloorNo   INT          NOT NULL,
    Capacity  INT          NOT NULL CHECK (Capacity > 0),
    -- HeadNurseID added after Nurse table
    PRIMARY KEY (WardID)
);

-- Nurse
CREATE TABLE Nurse (
    NurseID   INT          NOT NULL AUTO_INCREMENT,
    Name      VARCHAR(100) NOT NULL,
    WardID    INT          NOT NULL,             -- total participation → NOT NULL
    PRIMARY KEY (NurseID),
    CONSTRAINT fk_nurse_ward
        FOREIGN KEY (WardID) REFERENCES Ward(WardID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Multivalued attribute: Nurse shifts
CREATE TABLE Nurse_Shift (
    NurseID   INT         NOT NULL,
    Shift     VARCHAR(20) NOT NULL
        CHECK (Shift IN ('Morning','Evening','Night')),
    PRIMARY KEY (NurseID, Shift),
    CONSTRAINT fk_nshift_nurse
        FOREIGN KEY (NurseID) REFERENCES Nurse(NurseID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Resolve circular FK: Ward → HeadNurse
ALTER TABLE Ward
    ADD COLUMN HeadNurseID INT,
    ADD CONSTRAINT fk_ward_headnurse
        FOREIGN KEY (HeadNurseID) REFERENCES Nurse(NurseID)
        ON DELETE SET NULL ON UPDATE CASCADE;

-- Patient
-- Address stored as composite attributes (separate columns per Rule 7)
CREATE TABLE Patient (
    PatientID  INT          NOT NULL AUTO_INCREMENT,
    Name       VARCHAR(100) NOT NULL,
    DOB        DATE,
    BloodType  CHAR(3)      CHECK (BloodType IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    Street     VARCHAR(100),
    City       VARCHAR(50),
    State      VARCHAR(50),
    PRIMARY KEY (PatientID)
);

-- Emergency Contact (WEAK ENTITY of Patient)
-- PK = (PatientID + ContactName)
CREATE TABLE Emergency_Contact (
    PatientID    INT          NOT NULL,
    ContactName  VARCHAR(100) NOT NULL,          -- partial key
    Relation     VARCHAR(50),
    Phone        VARCHAR(15),
    PRIMARY KEY (PatientID, ContactName),        -- composite PK
    CONSTRAINT fk_ec_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
        ON DELETE CASCADE ON UPDATE CASCADE      -- weak entity → CASCADE
);

-- Doctor
CREATE TABLE Doctor (
    DoctorID       INT          NOT NULL AUTO_INCREMENT,
    Name           VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    Contact        VARCHAR(15),
    Experience     INT          CHECK (Experience >= 0),  -- years
    PRIMARY KEY (DoctorID)
);

-- Admission (Patient ↔ Ward M:N via associative entity)
CREATE TABLE Admission (
    AdmissionID  INT  NOT NULL AUTO_INCREMENT,
    PatientID    INT  NOT NULL,
    WardID       INT  NOT NULL,
    AdmitDate    DATE NOT NULL,
    DischargeDate DATE,                          -- NULL = still admitted
    Reason       VARCHAR(255),
    PRIMARY KEY (AdmissionID),
    CONSTRAINT fk_adm_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_adm_ward
        FOREIGN KEY (WardID) REFERENCES Ward(WardID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Medication / Drug
CREATE TABLE Medication (
    DrugID       INT          NOT NULL AUTO_INCREMENT,
    Name         VARCHAR(100) NOT NULL,
    Manufacturer VARCHAR(100),
    Type         VARCHAR(50),
    PRIMARY KEY (DrugID)
);

-- Treatment (Patient ↔ Doctor M:N via associative entity)
CREATE TABLE Treatment (
    TreatmentID INT          NOT NULL AUTO_INCREMENT,
    PatientID   INT          NOT NULL,
    DoctorID    INT          NOT NULL,
    Date        DATE         NOT NULL,
    Diagnosis   VARCHAR(255),
    PRIMARY KEY (TreatmentID),
    CONSTRAINT fk_treat_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_treat_doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Prescription (Doctor ↔ Medication M:N per Treatment)
CREATE TABLE Prescription (
    TreatmentID INT         NOT NULL,
    DrugID      INT         NOT NULL,
    Dosage      VARCHAR(50),
    Frequency   VARCHAR(50),                     -- e.g. Twice daily
    Duration    VARCHAR(50),                     -- e.g. 7 days
    PRIMARY KEY (TreatmentID, DrugID),
    CONSTRAINT fk_presc_treatment
        FOREIGN KEY (TreatmentID) REFERENCES Treatment(TreatmentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_presc_drug
        FOREIGN KEY (DrugID) REFERENCES Medication(DrugID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Lab Test (WEAK ENTITY of Patient, ordered by Doctor)
-- NOTE: Modelled as strong entity with composite natural key
-- PatientID + TestName + Date uniquely identifies each test
CREATE TABLE Lab_Test (
    TestID    INT          NOT NULL AUTO_INCREMENT,
    PatientID INT          NOT NULL,
    DoctorID  INT,
    TestName  VARCHAR(100) NOT NULL,
    Date      DATE         NOT NULL,
    Result    TEXT,
    Status    VARCHAR(50)  DEFAULT 'Pending'
        CHECK (Status IN ('Pending','In Progress','Completed')),
    PRIMARY KEY (TestID),
    CONSTRAINT fk_lt_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lt_doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ────────────────────────────────────────────────────────────
--  SAMPLE DATA
-- ────────────────────────────────────────────────────────────

INSERT INTO Ward (WardName, FloorNo, Capacity) VALUES
('General Ward',    1, 30),
('ICU',             2, 10),
('Pediatrics',      3, 20),
('Orthopedics',     1, 25),
('Cardiology Ward', 2, 15);

INSERT INTO Nurse (Name, WardID) VALUES
('Sunita Rao',    1),
('Meena Joshi',   2),
('Lakshmi Nair',  3),
('Rekha Singh',   4),
('Anita Sharma',  5);

INSERT INTO Nurse_Shift VALUES
(1,'Morning'), (1,'Evening'),
(2,'Night'),   (2,'Morning'),
(3,'Morning'),
(4,'Evening'), (4,'Night'),
(5,'Morning'), (5,'Evening');

UPDATE Ward SET HeadNurseID = 1 WHERE WardID = 1;
UPDATE Ward SET HeadNurseID = 2 WHERE WardID = 2;
UPDATE Ward SET HeadNurseID = 3 WHERE WardID = 3;
UPDATE Ward SET HeadNurseID = 4 WHERE WardID = 4;
UPDATE Ward SET HeadNurseID = 5 WHERE WardID = 5;

INSERT INTO Patient (Name, DOB, BloodType, Street, City, State) VALUES
('Amit Shah',    '1955-03-10', 'B+', '12 MG Road',   'Mumbai',    'Maharashtra'),
('Reena Gupta',  '1988-07-22', 'O+', '45 Park Street','Delhi',     'Delhi'),
('Arjun Verma',  '2001-11-05', 'A+', '8 Anna Salai',  'Chennai',   'Tamil Nadu'),
('Sunita Bose',  '1948-01-30', 'AB+','3 Hazra Road',  'Kolkata',   'West Bengal'),
('Kiran Bhat',   '1995-09-14', 'B-', '22 Brigade Rd', 'Bangalore', 'Karnataka'),
('Priya Iyer',   '1970-06-20', 'A-', '7 Nungambakkam','Chennai',   'Tamil Nadu');

INSERT INTO Emergency_Contact VALUES
(1, 'Meera Shah',   'Spouse',  '9900001111'),
(1, 'Raj Shah',     'Son',     '9900002222'),
(2, 'Ravi Gupta',   'Husband', '9900003333'),
(3, 'Sita Verma',   'Mother',  '9900004444'),
(4, 'Mohan Bose',   'Husband', '9900005555'),
(5, 'Anita Bhat',   'Sister',  '9900006666');

INSERT INTO Doctor (Name, Specialization, Contact, Experience) VALUES
('Dr. Mehta',    'Cardiology',    '9811111111', 15),
('Dr. Sharma',   'Neurology',     '9822222222', 12),
('Dr. Iyer',     'Orthopedics',   '9833333333', 10),
('Dr. Kapoor',   'Pediatrics',    '9844444444', 8),
('Dr. Reddy',    'General',       '9855555555', 20);

INSERT INTO Admission (PatientID, WardID, AdmitDate, DischargeDate, Reason) VALUES
(1, 5, DATE_SUB(CURDATE(), INTERVAL 10 DAY), NULL,                                   'Chest pain'),
(2, 1, DATE_SUB(CURDATE(), INTERVAL 5  DAY), DATE_SUB(CURDATE(), INTERVAL 2 DAY),    'Fever'),
(3, 4, DATE_SUB(CURDATE(), INTERVAL 15 DAY), DATE_SUB(CURDATE(), INTERVAL 8 DAY),    'Fracture'),
(4, 2, DATE_SUB(CURDATE(), INTERVAL 3  DAY), NULL,                                   'Stroke'),
(5, 1, DATE_SUB(CURDATE(), INTERVAL 1  DAY), NULL,                                   'Infection'),
(6, 3, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 15 DAY),   'Appendix');

INSERT INTO Medication (Name, Manufacturer, Type) VALUES
('Aspirin',     'Bayer',      'Analgesic'),
('Amoxicillin', 'GSK',        'Antibiotic'),
('Metformin',   'Sun Pharma', 'Antidiabetic'),
('Paracetamol', 'Cipla',      'Analgesic'),
('Atorvastatin','Pfizer',     'Statin');

INSERT INTO Treatment (PatientID, DoctorID, Date, Diagnosis) VALUES
(1, 1, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Hypertension'),
(2, 5, DATE_SUB(CURDATE(), INTERVAL 5  DAY), 'Viral Fever'),
(3, 3, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 'Femur Fracture'),
(4, 2, DATE_SUB(CURDATE(), INTERVAL 3  DAY), 'Ischemic Stroke'),
(5, 5, DATE_SUB(CURDATE(), INTERVAL 1  DAY), 'Bacterial Infection'),
(6, 4, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 'Appendicitis');

INSERT INTO Prescription VALUES
(1, 1, '100mg',  'Once daily',  '30 days'),
(1, 5, '20mg',   'Once daily',  '60 days'),
(2, 4, '500mg',  'Three times', '5 days'),
(3, 4, '1000mg', 'Twice daily', '7 days'),
(5, 2, '500mg',  'Three times', '10 days');

INSERT INTO Lab_Test (PatientID, DoctorID, TestName, Date, Result, Status) VALUES
(1, 1, 'ECG',           DATE_SUB(CURDATE(), INTERVAL 9  DAY), 'Abnormal',      'Completed'),
(1, 1, 'Blood Pressure',DATE_SUB(CURDATE(), INTERVAL 9  DAY), '150/95 mmHg',   'Completed'),
(2, 5, 'CBC',           DATE_SUB(CURDATE(), INTERVAL 4  DAY), 'WBC elevated',  'Completed'),
(4, 2, 'MRI Brain',     DATE_SUB(CURDATE(), INTERVAL 2  DAY), NULL,            'In Progress'),
(5, 5, 'Blood Culture', CURDATE(),                             NULL,            'Pending');

-- ────────────────────────────────────────────────────────────
--  QUERIES (from Section 14.4)
-- ────────────────────────────────────────────────────────────

-- Q1. All patients currently admitted (not yet discharged)
SELECT p.Name, w.WardName, a.AdmitDate,
       DATEDIFF(CURDATE(), a.AdmitDate) AS DaysAdmitted
FROM Patient p
JOIN Admission a ON p.PatientID = a.PatientID
JOIN Ward w ON a.WardID = w.WardID
WHERE a.DischargeDate IS NULL;

-- Q2. Doctors who treated more than 1 patient (threshold lowered for sample data)
SELECT d.Name AS Doctor, COUNT(DISTINCT t.PatientID) AS PatientCount
FROM Doctor d
JOIN Treatment t ON d.DoctorID = t.DoctorID
GROUP BY d.DoctorID, d.Name
HAVING COUNT(DISTINCT t.PatientID) > 1;

-- Q3. Nurses working Morning shift in Ward 1
SELECT n.Name FROM Nurse n
JOIN Nurse_Shift ns ON n.NurseID = ns.NurseID
WHERE n.WardID = 1 AND ns.Shift = 'Morning';

-- Q4. All prescriptions with patient, doctor and drug name
SELECT p.Name AS Patient, d.Name AS Doctor,
       m.Name AS Drug, pr.Dosage, pr.Frequency, pr.Duration
FROM Prescription pr
JOIN Treatment t  ON pr.TreatmentID = t.TreatmentID
JOIN Patient p    ON t.PatientID    = p.PatientID
JOIN Doctor d     ON t.DoctorID     = d.DoctorID
JOIN Medication m ON pr.DrugID      = m.DrugID;

-- Q5. Patients with pending lab tests
SELECT p.Name AS Patient, lt.TestName, lt.Date
FROM Lab_Test lt
JOIN Patient p ON lt.PatientID = p.PatientID
WHERE lt.Status = 'Pending';

-- Q6. Ward occupancy (current admitted patients per ward)
SELECT w.WardName, w.Capacity,
       COUNT(a.AdmissionID) AS CurrentOccupancy,
       (w.Capacity - COUNT(a.AdmissionID)) AS BedsAvailable
FROM Ward w
LEFT JOIN Admission a ON w.WardID = a.WardID AND a.DischargeDate IS NULL
GROUP BY w.WardID, w.WardName, w.Capacity;

-- Q7. Emergency contacts for all admitted patients
SELECT p.Name AS Patient, ec.ContactName, ec.Relation, ec.Phone
FROM Patient p
JOIN Emergency_Contact ec ON p.PatientID = ec.PatientID
JOIN Admission a ON p.PatientID = a.PatientID
WHERE a.DischargeDate IS NULL;


-- ============================================================
--  CASE STUDY 3 — E-COMMERCE DATABASE
-- ============================================================
DROP DATABASE IF EXISTS CS3_ECommerce;
CREATE DATABASE CS3_ECommerce CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE CS3_ECommerce;

-- ────────────────────────────────────────────────────────────
--  TABLES
-- ────────────────────────────────────────────────────────────

-- Category (self-referential for subcategories)
-- e.g. Electronics → Phones → Smartphones
CREATE TABLE Category (
    CatID       INT          NOT NULL AUTO_INCREMENT,
    CatName     VARCHAR(100) NOT NULL,
    ParentCatID INT,                             -- NULL = top-level category
    PRIMARY KEY (CatID),
    CONSTRAINT fk_cat_parent
        FOREIGN KEY (ParentCatID) REFERENCES Category(CatID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Product
CREATE TABLE Product (
    ProductID   INT           NOT NULL AUTO_INCREMENT,
    Name        VARCHAR(200)  NOT NULL,
    Description TEXT,
    BasePrice   DECIMAL(10,2) NOT NULL CHECK (BasePrice > 0),
    StockQty    INT           NOT NULL DEFAULT 0 CHECK (StockQty >= 0),
    Weight      DECIMAL(6,2),                    -- kg
    CatID       INT,
    PRIMARY KEY (ProductID),
    CONSTRAINT fk_prod_cat
        FOREIGN KEY (CatID) REFERENCES Category(CatID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Multivalued attribute: Product images
CREATE TABLE Product_Image (
    ProductID INT          NOT NULL,
    ImageURL  VARCHAR(500) NOT NULL,
    PRIMARY KEY (ProductID, ImageURL),
    CONSTRAINT fk_pimg_product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Vendor
CREATE TABLE Vendor (
    VendorID INT           NOT NULL AUTO_INCREMENT,
    Name     VARCHAR(100)  NOT NULL,
    Rating   DECIMAL(2,1)  CHECK (Rating BETWEEN 0 AND 5),
    Email    VARCHAR(150)  UNIQUE,
    Phone    VARCHAR(15),
    PRIMARY KEY (VendorID)
);

-- Vendor ↔ Product M:N (a vendor sells many products; a product sold by many vendors)
-- Relationship attributes: VendorPrice, DeliveryDays
CREATE TABLE Vendor_Product (
    VendorID      INT           NOT NULL,
    ProductID     INT           NOT NULL,
    VendorPrice   DECIMAL(10,2) NOT NULL CHECK (VendorPrice > 0),
    DeliveryDays  INT           DEFAULT 3,
    PRIMARY KEY (VendorID, ProductID),
    CONSTRAINT fk_vp_vendor
        FOREIGN KEY (VendorID)  REFERENCES Vendor(VendorID)  ON DELETE CASCADE,
    CONSTRAINT fk_vp_product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID) ON DELETE CASCADE
);

-- Customer
CREATE TABLE Customer (
    CustID         INT          NOT NULL AUTO_INCREMENT,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    DateJoined     DATE         DEFAULT (CURDATE()),
    LoyaltyPoints  INT          DEFAULT 0 CHECK (LoyaltyPoints >= 0),
    PRIMARY KEY (CustID)
);

-- Multivalued attribute: Customer emails
CREATE TABLE Customer_Email (
    CustID  INT          NOT NULL,
    Email   VARCHAR(150) NOT NULL UNIQUE,
    PRIMARY KEY (CustID, Email),
    CONSTRAINT fk_cemail_cust
        FOREIGN KEY (CustID) REFERENCES Customer(CustID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Customer Address (WEAK ENTITY of Customer)
-- Type: Home / Work / Other
CREATE TABLE Address (
    CustID    INT          NOT NULL,
    AddressID INT          NOT NULL,             -- partial key
    Street    VARCHAR(100),
    City      VARCHAR(50),
    State     VARCHAR(50),
    Country   VARCHAR(50)  DEFAULT 'India',
    Pincode   CHAR(6),
    Type      VARCHAR(20)  DEFAULT 'Home'
        CHECK (Type IN ('Home','Work','Other')),
    PRIMARY KEY (CustID, AddressID),             -- composite PK (weak entity)
    CONSTRAINT fk_addr_cust
        FOREIGN KEY (CustID) REFERENCES Customer(CustID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Cart
CREATE TABLE Cart (
    CartID     INT  NOT NULL AUTO_INCREMENT,
    CustID     INT  NOT NULL UNIQUE,             -- one cart per customer
    CreatedAt  DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (CartID),
    CONSTRAINT fk_cart_cust
        FOREIGN KEY (CustID) REFERENCES Customer(CustID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Cart Items
CREATE TABLE Cart_Item (
    CartID    INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity  INT NOT NULL DEFAULT 1 CHECK (Quantity > 0),
    PRIMARY KEY (CartID, ProductID),
    CONSTRAINT fk_ci_cart
        FOREIGN KEY (CartID)    REFERENCES Cart(CartID)       ON DELETE CASCADE,
    CONSTRAINT fk_ci_product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID) ON DELETE CASCADE
);

-- Orders
CREATE TABLE Orders (
    OrderID    INT          NOT NULL AUTO_INCREMENT,
    CustID     INT          NOT NULL,
    OrderDate  DATETIME     DEFAULT CURRENT_TIMESTAMP,
    Status     VARCHAR(50)  DEFAULT 'PLACED'
        CHECK (Status IN ('PLACED','CONFIRMED','SHIPPED','DELIVERED','CANCELLED','RETURNED')),
    ShipStreet VARCHAR(100),
    ShipCity   VARCHAR(50),
    ShipState  VARCHAR(50),
    PRIMARY KEY (OrderID),
    CONSTRAINT fk_order_cust
        FOREIGN KEY (CustID) REFERENCES Customer(CustID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Order Item (WEAK ENTITY of Order)
-- PK = (OrderID + ItemSeq)
CREATE TABLE Order_Item (
    OrderID   INT           NOT NULL,
    ItemSeq   INT           NOT NULL,            -- partial key
    ProductID INT,
    Quantity  INT           NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice > 0),
    Discount  DECIMAL(5,2)  DEFAULT 0.00,
    PRIMARY KEY (OrderID, ItemSeq),              -- composite PK (weak entity)
    CONSTRAINT fk_oi_order
        FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID)    ON DELETE CASCADE,
    CONSTRAINT fk_oi_product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID) ON DELETE SET NULL
);

-- Payment (1:1 with Order — each order has one payment)
CREATE TABLE Payment (
    PaymentID INT           NOT NULL AUTO_INCREMENT,
    OrderID   INT           NOT NULL UNIQUE,     -- 1:1 with Order
    Method    VARCHAR(50)   NOT NULL
        CHECK (Method IN ('Card','UPI','NetBanking','Cash','Wallet')),
    Amount    DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    TxnID     VARCHAR(100)  UNIQUE,
    Status    VARCHAR(50)   DEFAULT 'Pending'
        CHECK (Status IN ('Pending','Success','Failed','Refunded')),
    PaidAt    DATETIME,
    PRIMARY KEY (PaymentID),
    CONSTRAINT fk_pay_order
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Review (one review per Customer–Product pair)
CREATE TABLE Review (
    ReviewID   INT       NOT NULL AUTO_INCREMENT,
    CustID     INT       NOT NULL,
    ProductID  INT       NOT NULL,
    Rating     TINYINT   NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment    TEXT,
    ReviewDate DATE      DEFAULT (CURDATE()),
    PRIMARY KEY (ReviewID),
    UNIQUE KEY uq_review (CustID, ProductID),    -- one review per customer-product
    CONSTRAINT fk_rev_cust
        FOREIGN KEY (CustID)     REFERENCES Customer(CustID)   ON DELETE CASCADE,
    CONSTRAINT fk_rev_product
        FOREIGN KEY (ProductID)  REFERENCES Product(ProductID) ON DELETE CASCADE
);

-- ────────────────────────────────────────────────────────────
--  SAMPLE DATA
-- ────────────────────────────────────────────────────────────

-- Categories (self-referential hierarchy)
INSERT INTO Category (CatID, CatName, ParentCatID) VALUES
(1,  'Electronics',    NULL),
(2,  'Phones',         1),
(3,  'Smartphones',    2),
(4,  'Laptops',        1),
(5,  'Clothing',       NULL),
(6,  'Men',            5),
(7,  'Women',          5),
(8,  'Books',          NULL),
(9,  'Fiction',        8),
(10, 'Non-Fiction',    8);

INSERT INTO Product (Name, Description, BasePrice, StockQty, Weight, CatID) VALUES
('iPhone 15',       'Apple smartphone 256GB',    79999.00, 50,  0.17, 3),
('Samsung S24',     'Samsung flagship phone',    69999.00, 40,  0.17, 3),
('Dell XPS 13',     'Ultrabook 16GB RAM',        99999.00, 20,  1.20, 4),
('HP Pavilion',     'Budget laptop 8GB RAM',     54999.00, 30,  1.80, 4),
('Men T-Shirt',     'Cotton casual wear',          799.00, 200, 0.20, 6),
('Women Kurta',     'Ethnic wear',                1299.00, 150, 0.30, 7),
('Atomic Habits',   'Self-help book',              449.00, 100, 0.35, 10),
('The Alchemist',   'Fiction novel',               299.00, 80,  0.25, 9),
('OnePlus 12',      'OnePlus flagship 512GB',    64999.00, 35,  0.20, 3),
('MacBook Air M3',  'Apple ultrabook 8GB',       114999.00, 15, 1.24, 4);

INSERT INTO Product_Image VALUES
(1, 'https://img.store.com/iphone15_1.jpg'),
(1, 'https://img.store.com/iphone15_2.jpg'),
(2, 'https://img.store.com/s24_1.jpg'),
(3, 'https://img.store.com/dellxps_1.jpg'),
(7, 'https://img.store.com/atomichabits.jpg');

INSERT INTO Vendor (Name, Rating, Email, Phone) VALUES
('TechZone',      4.5, 'techzone@vendor.com',   '9800001111'),
('BookWorld',     4.2, 'bookworld@vendor.com',  '9800002222'),
('FashionHub',    4.0, 'fashionhub@vendor.com', '9800003333'),
('GadgetPro',     4.7, 'gadgetpro@vendor.com',  '9800004444'),
('MegaMart',      3.8, 'megamart@vendor.com',   '9800005555');

INSERT INTO Vendor_Product VALUES
(1, 1, 78999.00, 2),
(1, 2, 68999.00, 2),
(1, 3, 98999.00, 3),
(4, 1, 79500.00, 1),
(4, 9, 63999.00, 2),
(4,10,113999.00, 4),
(2, 7,   440.00, 3),
(2, 8,   290.00, 3),
(3, 5,   780.00, 5),
(3, 6,  1250.00, 5);

INSERT INTO Customer (FirstName, LastName, DateJoined, LoyaltyPoints) VALUES
('Rahul',   'Sharma',  '2022-06-15', 1200),
('Priya',   'Mehta',   '2023-01-10', 850),
('Anil',    'Kumar',   '2021-11-20', 3400),
('Sneha',   'Joshi',   '2023-08-05', 200),
('Vikram',  'Singh',   '2022-03-18', 5100),
('Meena',   'Iyer',    '2024-01-02', 50);

INSERT INTO Customer_Email VALUES
(1, 'rahul@gmail.com'),  (1, 'rahul.work@company.com'),
(2, 'priya@gmail.com'),
(3, 'anil@gmail.com'),
(4, 'sneha@gmail.com'),  (4, 'sneha.joshi@yahoo.com'),
(5, 'vikram@gmail.com'),
(6, 'meena@gmail.com');

INSERT INTO Address VALUES
(1, 1, '12 Hill Road',    'Mumbai',    'Maharashtra', 'India', '400050', 'Home'),
(1, 2, 'Tower B, TechPark','Pune',     'Maharashtra', 'India', '411001', 'Work'),
(2, 1, '5 Lodi Colony',   'Delhi',     'Delhi',       'India', '110003', 'Home'),
(3, 1, '8 Indiranagar',   'Bangalore', 'Karnataka',   'India', '560038', 'Home'),
(4, 1, '22 Anna Nagar',   'Chennai',   'Tamil Nadu',  'India', '600040', 'Home'),
(5, 1, '9 Park Street',   'Kolkata',   'West Bengal', 'India', '700016', 'Home');

INSERT INTO Cart (CustID) VALUES (1),(2),(3),(4),(5),(6);

INSERT INTO Cart_Item VALUES
(1, 1, 1), (1, 7, 2),
(2, 5, 3),
(3, 3, 1),
(6, 2, 1);

INSERT INTO Orders (CustID, OrderDate, Status, ShipStreet, ShipCity, ShipState) VALUES
(1, DATE_SUB(NOW(), INTERVAL 30 DAY), 'DELIVERED', '12 Hill Road',    'Mumbai',    'Maharashtra'),
(2, DATE_SUB(NOW(), INTERVAL 15 DAY), 'DELIVERED', '5 Lodi Colony',   'Delhi',     'Delhi'),
(3, DATE_SUB(NOW(), INTERVAL 5  DAY), 'SHIPPED',   '8 Indiranagar',   'Bangalore', 'Karnataka'),
(1, DATE_SUB(NOW(), INTERVAL 2  DAY), 'CONFIRMED', '12 Hill Road',    'Mumbai',    'Maharashtra'),
(5, DATE_SUB(NOW(), INTERVAL 10 DAY), 'DELIVERED', '9 Park Street',   'Kolkata',   'West Bengal'),
(4, NOW(),                            'PLACED',    '22 Anna Nagar',   'Chennai',   'Tamil Nadu');

USE CS3_ECommerce;
ALTER TABLE Order_Item
    MODIFY COLUMN Discount DECIMAL(10,2) DEFAULT 0.00;

INSERT INTO Order_Item VALUES
(1, 1, 1,  1, 79999.00, 0.00),
(1, 2, 7,  2,   449.00, 0.00),
(2, 1, 5,  3,   799.00, 50.00),
(3, 1, 3,  1, 99999.00, 2000.00),
(4, 1, 2,  1, 69999.00, 0.00),
(5, 1, 10, 1,114999.00, 5000.00),
(6, 1, 8,  1,   299.00, 0.00);

INSERT INTO Payment (OrderID, Method, Amount, TxnID, Status, PaidAt) VALUES
(1, 'Card',       80448.00, 'TXN001', 'Success', DATE_SUB(NOW(), INTERVAL 30 DAY)),
(2, 'UPI',         2247.00, 'TXN002', 'Success', DATE_SUB(NOW(), INTERVAL 15 DAY)),
(3, 'NetBanking', 97999.00, 'TXN003', 'Success', DATE_SUB(NOW(), INTERVAL 5  DAY)),
(4, 'Card',       69999.00, 'TXN004', 'Pending', NULL),
(5, 'Card',      109999.00, 'TXN005', 'Success', DATE_SUB(NOW(), INTERVAL 10 DAY));

INSERT INTO Review (CustID, ProductID, Rating, Comment, ReviewDate) VALUES
(1, 1, 5, 'Amazing phone! Worth every rupee.',        DATE_SUB(CURDATE(), INTERVAL 25 DAY)),
(1, 7, 4, 'Great book, changed my habits.',           DATE_SUB(CURDATE(), INTERVAL 28 DAY)),
(2, 5, 3, 'Good quality but sizing runs large.',      DATE_SUB(CURDATE(), INTERVAL 10 DAY)),
(3, 3, 5, 'Superb laptop, fast and lightweight.',     DATE_SUB(CURDATE(), INTERVAL 3  DAY)),
(5,10, 5, 'MacBook M3 is just incredible.',           DATE_SUB(CURDATE(), INTERVAL 8  DAY));

-- ────────────────────────────────────────────────────────────
--  QUERIES (from Section 15.3)
-- ────────────────────────────────────────────────────────────

-- Q1. Top 5 best-selling products by revenue
SELECT p.Name,
       SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM Product p
JOIN Order_Item oi ON p.ProductID = oi.ProductID
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.Status = 'DELIVERED'
GROUP BY p.ProductID, p.Name
ORDER BY Revenue DESC
LIMIT 5;

-- Q2. Customers who have never placed any order
SELECT c.FirstName, c.LastName
FROM Customer c
LEFT JOIN Orders o ON c.CustID = o.CustID
WHERE o.OrderID IS NULL;

-- Q3. Average product rating per category
SELECT cat.CatName,
       ROUND(AVG(r.Rating), 2) AS AvgRating,
       COUNT(r.ReviewID) AS TotalReviews
FROM Category cat
JOIN Product p ON cat.CatID = p.CatID
JOIN Review r ON p.ProductID = r.ProductID
GROUP BY cat.CatID, cat.CatName
ORDER BY AvgRating DESC;

-- Q4. All orders with customer name, product, quantity and amount
SELECT o.OrderID,
       CONCAT(c.FirstName, ' ', c.LastName) AS Customer,
       p.Name AS Product,
       oi.Quantity,
       ROUND(oi.Quantity * oi.UnitPrice - oi.Discount, 2) AS NetAmount,
       o.Status
FROM Orders o
JOIN Customer c   ON o.CustID      = c.CustID
JOIN Order_Item oi ON o.OrderID    = oi.OrderID
JOIN Product p    ON oi.ProductID  = p.ProductID;

-- Q5. Products with stock below 25
SELECT ProductID, Name, StockQty FROM Product WHERE StockQty < 25;

-- Q6. Vendors selling a specific product (iPhone 15)
SELECT v.Name AS Vendor, vp.VendorPrice, vp.DeliveryDays
FROM Vendor_Product vp
JOIN Vendor v ON vp.VendorID = vp.VendorID
JOIN Product p ON vp.ProductID = p.ProductID
WHERE p.Name = 'iPhone 15';

-- Q7. Customers with their total spend and loyalty points
SELECT CONCAT(c.FirstName,' ',c.LastName) AS Customer,
       c.LoyaltyPoints,
       COALESCE(SUM(pay.Amount), 0) AS TotalSpent
FROM Customer c
LEFT JOIN Orders o   ON c.CustID   = o.CustID
LEFT JOIN Payment pay ON o.OrderID = pay.OrderID
  AND pay.Status = 'Success'
GROUP BY c.CustID, c.FirstName, c.LastName, c.LoyaltyPoints
ORDER BY TotalSpent DESC;

-- Q8. Category hierarchy (parent → child)
SELECT
    COALESCE(p.CatName, 'Top Level') AS ParentCategory,
    c.CatName AS SubCategory
FROM Category c
LEFT JOIN Category p ON c.ParentCatID = p.CatID
ORDER BY ParentCategory, SubCategory;

-- ============================================================
--  END OF FILE
--  Case Study 1 → USE CS1_University
--  Case Study 2 → USE CS2_Hospital
--  Case Study 3 → USE CS3_ECommerce
-- ============================================================