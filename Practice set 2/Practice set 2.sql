CREATE DATABASE Set1_Bookstore;
USE Set1_Bookstore;

CREATE TABLE Authors(
AuthorID INT PRIMARY KEY,
Name VARCHAR(50),
Country VARCHAR(50),
DOB DATE
);

CREATE TABLE Categories(
CategoryID INT PRIMARY KEY,
CategoryName VARCHAR(50)
);

CREATE TABLE Books(
BookID INT PRIMARY KEY,
Title VARCHAR(100),
AuthorID INT,
CategoryID INT,
Price INT,
Stock INT,
PublishedYear INT,
FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID),
FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
Phone VARCHAR(15),
Address VARCHAR(100)
);

CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate DATE,
Status VARCHAR(20),
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Authors VALUES
(1,'Author1','India','1990-01-01'),
(2,'Author2','USA','1985-02-02'),
(3,'Author3','UK','1980-03-03'),
(4,'Author4','India','1975-04-04'),
(5,'Author5','India','1995-05-05');

INSERT INTO Categories VALUES
(1,'Tech'),(2,'Fiction'),(3,'Finance'),(4,'History'),(5,'Science');

INSERT INTO Books VALUES
(1,'SQL Guide',1,1,600,5,2020),
(2,'Finance Book',2,3,800,10,2018),
(3,'History Guide',3,4,400,3,2016),
(4,'Science Book',4,5,900,7,2021),
(5,'Fiction Story',5,2,300,15,2010);

INSERT INTO Customers VALUES
(1,'Amit','a@gmail.com','98','Mumbai'),
(2,'Ravi','r@gmail.com','99','Delhi'),
(3,'Sneha','s@gmail.com','97','Pune'),
(4,'Anu','a2@gmail.com','96','Mumbai'),
(5,'Raj','r2@gmail.com','95','Delhi');

INSERT INTO Orders VALUES
(1,1,CURDATE(),'Pending'),
(2,2,'2026-03-10','Completed'),
(3,3,'2026-03-12','Pending'),
(4,1,'2026-03-15','Completed'),
(5,4,'2026-03-16','Pending');

-- Q1
SELECT * FROM Books WHERE Price > 500;

-- Q2
SELECT * FROM Books WHERE PublishedYear > 2015;

-- Q3
SELECT * FROM Customers WHERE Address='Mumbai';

-- Q4
SELECT B.* FROM Books B JOIN Authors A ON B.AuthorID=A.AuthorID WHERE A.Name='Author1';

-- Q5
SELECT * FROM Books ORDER BY Price DESC LIMIT 3;

-- Q6
SELECT CategoryID, COUNT(*) FROM Books GROUP BY CategoryID;

-- Q7
SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Q8
SELECT CustomerID, COUNT(*) FROM Orders GROUP BY CustomerID;

-- Q9
SELECT * FROM Books WHERE Stock < 10;

-- Q10
SELECT AuthorID, COUNT(*) FROM Books GROUP BY AuthorID HAVING COUNT(*) > 5;

-- Q11
SELECT B.Title, C.CategoryName FROM Books B JOIN Categories C ON B.CategoryID=C.CategoryID;

-- Q12
SELECT SUM(Price) FROM Books;

-- Q13
SELECT * FROM Orders WHERE Status='Pending';

-- Q14
SELECT * FROM Authors WHERE Country='India';

-- Q15
SELECT * FROM Customers WHERE CustomerID NOT IN (SELECT CustomerID FROM Orders);

-- Q16
SELECT CategoryID, AVG(Price) FROM Books GROUP BY CategoryID;

-- Q17
SELECT * FROM Books ORDER BY PublishedYear DESC;

-- Q18
SELECT CustomerID, MAX(OrderDate) FROM Orders GROUP BY CustomerID;

-- Q19
SELECT * FROM Categories WHERE CategoryID NOT IN (SELECT CategoryID FROM Books);

-- Q20
SELECT DISTINCT Address FROM Customers;

-- Q21
SELECT COUNT(*) FROM Customers;

-- Q22
SELECT O.OrderID, C.Name, O.OrderDate 
FROM Orders O JOIN Customers C ON O.CustomerID=C.CustomerID;

-- Q23
SELECT CategoryID, MIN(Price) FROM Books GROUP BY CategoryID;

-- Q24
SELECT DISTINCT CustomerID FROM Orders;

-- Q25
SELECT * FROM Books WHERE Title LIKE '%Guide%';


-- SET 2 HOSPITAL MANAGEMENT SYSTEM-------

CREATE DATABASE Set2_Hospital;
USE Set2_Hospital;

CREATE TABLE Departments(
DeptID INT PRIMARY KEY,
DeptName VARCHAR(50),
Location VARCHAR(50)
);

CREATE TABLE Doctors(
DoctorID INT PRIMARY KEY,
Name VARCHAR(50),
Specialization VARCHAR(50),
Phone VARCHAR(15),
JoiningDate DATE,
DeptID INT,
FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Patients(
PatientID INT PRIMARY KEY,
Name VARCHAR(50),
DOB DATE,
Gender VARCHAR(10),
Phone VARCHAR(15)
);

CREATE TABLE Appointments(
AppointmentID INT PRIMARY KEY,
PatientID INT,
DoctorID INT,
Date DATE,
Time TIME,
Status VARCHAR(20),
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE Bills(
BillID INT PRIMARY KEY,
PatientID INT,
Amount INT,
BillDate DATE,
PaymentStatus VARCHAR(20),
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

INSERT INTO Departments VALUES
(1,'Cardiology','Block A'),
(2,'Neurology','Block B'),
(3,'Orthopedic','Block C'),
(4,'Dermatology','Block D'),
(5,'Pediatrics','Block E');

INSERT INTO Doctors VALUES
(1,'Dr Sharma','Cardiology','9811111111','2019-05-10',1),
(2,'Dr Mehta','Neurology','9822222222','2021-07-15',2),
(3,'Dr Khan','Orthopedic','9833333333','2018-03-20',3),
(4,'Dr Patel','Cardiology','9844444444','2022-01-10',1),
(5,'Dr Roy','Dermatology','9855555555','2020-11-05',4);

INSERT INTO Patients VALUES
(1,'Amit','1955-06-10','Male','9871111111'),
(2,'Sneha','2000-02-15','Female','9872222222'),
(3,'Ravi','1960-09-20','Male','9873333333'),
(4,'Anjali','1998-01-25','Female','9874444444'),
(5,'Arjun','2010-12-05','Male','9875555555');

INSERT INTO Appointments VALUES
(1,1,1,CURDATE(),'10:00:00','Completed'),
(2,2,2,CURDATE(),'11:00:00','Cancelled'),
(3,3,1,'2026-03-15','09:30:00','Completed'),
(4,4,3,'2026-03-16','12:00:00','Pending'),
(5,1,1,'2026-03-17','14:00:00','Completed');

INSERT INTO Bills VALUES
(1,1,7000,'2026-03-10','Paid'),
(2,2,3000,'2026-03-12','Unpaid'),
(3,3,8000,'2026-03-13','Paid'),
(4,4,2000,'2026-03-14','Unpaid'),
(5,1,6000,'2026-03-15','Paid');

-- Q1
SELECT * FROM Doctors WHERE Specialization='Cardiology';

-- Q2
SELECT * FROM Patients 
WHERE TIMESTAMPDIFF(YEAR, DOB, CURDATE()) > 60;

-- Q3
SELECT * FROM Appointments WHERE Date = CURDATE();

-- Q4
SELECT D.DeptName, COUNT(P.PatientID)
FROM Departments D
LEFT JOIN Doctors Doc ON D.DeptID = Doc.DeptID
LEFT JOIN Appointments A ON Doc.DoctorID = A.DoctorID
LEFT JOIN Patients P ON A.PatientID = P.PatientID
GROUP BY D.DeptName;

-- Q5
SELECT P.* FROM Patients P
JOIN Appointments A ON P.PatientID = A.PatientID
WHERE A.DoctorID = 1;

-- Q6
SELECT * FROM Bills WHERE Amount > 5000;

-- Q7
SELECT * FROM Bills WHERE PaymentStatus='Unpaid';

-- Q8
SELECT DoctorID, COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY DoctorID
ORDER BY TotalAppointments DESC
LIMIT 1;

-- Q9
SELECT * FROM Patients
WHERE PatientID NOT IN (SELECT PatientID FROM Appointments);

-- Q10
SELECT * FROM Patients ORDER BY DOB ASC LIMIT 1;

-- Q11
SELECT D.DeptName, AVG(B.Amount)
FROM Bills B
JOIN Patients P ON B.PatientID = P.PatientID
JOIN Appointments A ON P.PatientID = A.PatientID
JOIN Doctors Doc ON A.DoctorID = Doc.DoctorID
JOIN Departments D ON Doc.DeptID = D.DeptID
GROUP BY D.DeptName;

-- Q12
SELECT * FROM Doctors WHERE JoiningDate > '2020-01-01';

-- Q13
SELECT * FROM Patients WHERE Name LIKE 'A%';

-- Q14
SELECT * FROM Appointments WHERE Status='Cancelled';

-- Q15
SELECT Date, COUNT(*) FROM Appointments GROUP BY Date;

-- Q16
SELECT PatientID, COUNT(*) 
FROM Appointments
GROUP BY PatientID
HAVING COUNT(*) > 3;

-- Q17
SELECT D.DeptName, Doc.Name
FROM Doctors Doc
JOIN Departments D ON Doc.DeptID = D.DeptID;

-- Q18
SELECT * FROM Doctors WHERE Specialization='Neurology';

-- Q19
SELECT PatientID, SUM(Amount) FROM Bills GROUP BY PatientID;

-- Q20
SELECT PatientID, SUM(Amount) AS Total
FROM Bills
GROUP BY PatientID
ORDER BY Total DESC
LIMIT 5;

-- Q21
SELECT A.AppointmentID, P.Name, D.Name
FROM Appointments A
JOIN Patients P ON A.PatientID = P.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID;

-- Q22
SELECT * FROM Departments
WHERE DeptID NOT IN (SELECT DeptID FROM Doctors);

-- Q23
SELECT * FROM Doctors WHERE Phone LIKE '98%';

-- Q24
SELECT * FROM Appointments
WHERE Date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- Q25
SELECT Doc.Name, SUM(B.Amount)
FROM Doctors Doc
JOIN Appointments A ON Doc.DoctorID = A.DoctorID
JOIN Bills B ON A.PatientID = B.PatientID
GROUP BY Doc.Name;


-- SET 3 UNIVERSITY MANAGEMENT SYSTEM ---

CREATE DATABASE Set3_University;
USE Set3_University;

CREATE TABLE Departments(
DeptID INT PRIMARY KEY,
DeptName VARCHAR(50),
HOD VARCHAR(50)
);

CREATE TABLE Students(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
DOB DATE,
Gender VARCHAR(10),
DeptID INT,
Email VARCHAR(50),
FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Courses(
CourseID INT PRIMARY KEY,
CourseName VARCHAR(50),
DeptID INT,
Credits INT,
FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Faculty(
FacultyID INT PRIMARY KEY,
Name VARCHAR(50),
DeptID INT,
Email VARCHAR(50),
FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Enrollments(
EnrollmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT,
Semester VARCHAR(20),
Grade VARCHAR(5),
FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1,'Computer Science','Dr A'),
(2,'Physics','Dr B'),
(3,'Mathematics','Dr C'),
(4,'Chemistry','Dr D'),
(5,'Biology','Dr E');

INSERT INTO Students VALUES
(1,'Amit','2002-01-01','Male',1,'a@gmail.com'),
(2,'Sneha','1999-02-02','Female',2,'s@gmail.com'),
(3,'Ravi','2001-03-03','Male',1,'r@gmail.com'),
(4,'Anjali','2003-04-04','Female',3,'an@gmail.com'),
(5,'Sohan','1998-05-05','Male',2,'so@gmail.com');

INSERT INTO Courses VALUES
(1,'Data Structures',1,4),
(2,'Quantum Physics',2,5),
(3,'Algebra',3,3),
(4,'Organic Chemistry',4,4),
(5,'Genetics',5,4);

INSERT INTO Faculty VALUES
(1,'Prof A',1,'p1@gmail.com'),
(2,'Prof B',2,'p2@gmail.com'),
(3,'Prof C',3,'p3@gmail.com'),
(4,'Prof D',4,'p4@gmail.com'),
(5,'Prof E',5,'p5@gmail.com');

INSERT INTO Enrollments VALUES
(1,1,1,'Sem1','A'),
(2,2,2,'Sem1','B'),
(3,3,1,'Sem2','A'),
(4,4,3,'Sem1','C'),
(5,5,2,'Sem2','B');

-- Q1
SELECT S.* FROM Students S
JOIN Departments D ON S.DeptID=D.DeptID
WHERE D.DeptName='Computer Science';

-- Q2
SELECT * FROM Courses WHERE Credits > 3;

-- Q3
SELECT * FROM Students WHERE DOB > '2000-01-01';

-- Q4
SELECT CourseID, AVG(CAST(Grade AS CHAR))
FROM Enrollments GROUP BY CourseID;

-- Q5
SELECT F.* FROM Faculty F
JOIN Departments D ON F.DeptID=D.DeptID
WHERE D.DeptName='Physics';

-- Q6
SELECT DeptID, COUNT(*) FROM Students GROUP BY DeptID;

-- Q7
SELECT * FROM Courses WHERE CourseID=1;

-- Q8
SELECT * FROM Students
WHERE StudentID NOT IN (SELECT StudentID FROM Enrollments);

-- Q9
SELECT StudentID FROM Enrollments
ORDER BY Grade DESC LIMIT 3;

-- Q10
SELECT StudentID, COUNT(*) FROM Enrollments
GROUP BY StudentID HAVING COUNT(*) > 4;

-- Q11
SELECT * FROM Courses
WHERE CourseID NOT IN (SELECT CourseID FROM Enrollments);

-- Q12
SELECT D.DeptName, COUNT(F.FacultyID)
FROM Departments D LEFT JOIN Faculty F
ON D.DeptID=F.DeptID GROUP BY D.DeptName;

-- Q13
SELECT * FROM Enrollments WHERE StudentID=1;

-- Q14
SELECT * FROM Students WHERE Name LIKE 'S%';

-- Q15
SELECT * FROM Students ORDER BY DOB DESC LIMIT 1;

-- Q16
SELECT StudentID, AVG(CAST(Grade AS CHAR))
FROM Enrollments GROUP BY StudentID;

-- Q17
SELECT * FROM Departments
WHERE DeptID NOT IN (SELECT DeptID FROM Students);

-- Q18
SELECT Email FROM Faculty;

-- Q19
SELECT S.* FROM Students S
JOIN Enrollments E ON S.StudentID=E.StudentID
JOIN Courses C ON E.CourseID=C.CourseID
WHERE C.CourseName='Algebra';

-- Q20
SELECT StudentID, SUM(Credits)
FROM Enrollments E JOIN Courses C
ON E.CourseID=C.CourseID
GROUP BY StudentID;

-- Q21
SELECT * FROM Enrollments WHERE Grade='F';

-- Q22
SELECT CourseID, COUNT(*) FROM Enrollments
GROUP BY CourseID ORDER BY COUNT(*) DESC;

-- Q23
SELECT CourseID, Grade, COUNT(*)
FROM Enrollments GROUP BY CourseID, Grade;

-- Q24
SELECT S.Name, D.DeptName
FROM Students S JOIN Departments D
ON S.DeptID=D.DeptID;

-- Q25
SELECT * FROM Faculty ORDER BY FacultyID ASC LIMIT 1;



-- SET 4 AIRLINE RESERVATION SYSTEM ----

CREATE DATABASE Set4_Airline;
USE Set4_Airline;

CREATE TABLE Airlines(
AirlineID INT PRIMARY KEY,
AirlineName VARCHAR(50),
Country VARCHAR(50)
);

CREATE TABLE Flights(
FlightID INT PRIMARY KEY,
AirlineID INT,
Source VARCHAR(50),
Destination VARCHAR(50),
DepartureTime TIME,
ArrivalTime TIME,
Price INT,
FOREIGN KEY (AirlineID) REFERENCES Airlines(AirlineID)
);

CREATE TABLE Passengers(
PassengerID INT PRIMARY KEY,
Name VARCHAR(50),
PassportNo VARCHAR(20),
Nationality VARCHAR(50),
DOB DATE
);

CREATE TABLE Bookings(
BookingID INT PRIMARY KEY,
FlightID INT,
PassengerID INT,
BookingDate DATE,
SeatNo VARCHAR(10),
Status VARCHAR(20),
FOREIGN KEY (FlightID) REFERENCES Flights(FlightID),
FOREIGN KEY (PassengerID) REFERENCES Passengers(PassengerID)
);

CREATE TABLE Payments(
PaymentID INT PRIMARY KEY,
BookingID INT,
Amount INT,
PaymentDate DATE,
Method VARCHAR(20),
FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);


INSERT INTO Airlines VALUES
(1,'Air India','India'),
(2,'IndiGo','India'),
(3,'Emirates','UAE'),
(4,'Delta','USA'),
(5,'Qatar Airways','Qatar');

INSERT INTO Flights VALUES
(1,1,'Delhi','Mumbai','10:00:00','12:00:00',6000),
(2,2,'Mumbai','Delhi','18:30:00','20:30:00',5500),
(3,3,'Delhi','Dubai','09:00:00','12:00:00',15000),
(4,4,'NY','LA','07:00:00','10:00:00',20000),
(5,5,'Doha','Delhi','22:00:00','02:00:00',12000);

INSERT INTO Passengers VALUES
(1,'Amit','M123','India','2000-01-01'),
(2,'Sneha','M456','India','1998-02-02'),
(3,'Ravi','A789','USA','2001-03-03'),
(4,'Anjali','B111','India','1999-04-04'),
(5,'Raj','C222','UK','2002-05-05');

INSERT INTO Bookings VALUES
(1,1,1,CURDATE(),'A1','Confirmed'),
(2,2,2,'2026-03-10','B2','Cancelled'),
(3,1,3,'2026-03-12','C3','Confirmed'),
(4,3,1,'2026-03-15','D4','Confirmed'),
(5,2,4,'2026-03-16','E5','Pending');

INSERT INTO Payments VALUES
(1,1,6000,'2026-03-10','Card'),
(2,2,5500,'2026-03-11','UPI'),
(3,3,6000,'2026-03-12','Cash'),
(4,4,15000,'2026-03-15','Card'),
(5,5,5500,'2026-03-16','UPI');

-- Q1
SELECT * FROM Flights WHERE Source='Delhi' AND Destination='Mumbai';

-- Q2
SELECT * FROM Flights WHERE DepartureTime > '18:00:00';

-- Q3
SELECT * FROM Passengers WHERE Nationality='India';

-- Q4
SELECT * FROM Bookings WHERE Status='Confirmed';

-- Q5
SELECT B.* FROM Bookings B
JOIN Passengers P ON B.PassengerID=P.PassengerID
WHERE P.Name='Amit';

-- Q6
SELECT AirlineID, COUNT(*) FROM Flights GROUP BY AirlineID;

-- Q7
SELECT PassengerID, COUNT(*) FROM Bookings
GROUP BY PassengerID HAVING COUNT(*) > 3;

-- Q8
SELECT * FROM Flights ORDER BY Price DESC LIMIT 1;

-- Q9
SELECT * FROM Airlines WHERE Country='USA';

-- Q10
SELECT * FROM Bookings
WHERE BookingDate >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- Q11
SELECT AirlineID, AVG(Price) FROM Flights GROUP BY AirlineID;

-- Q12
SELECT * FROM Passengers
WHERE PassengerID NOT IN (SELECT PassengerID FROM Bookings);

-- Q13
SELECT * FROM Flights
WHERE FlightID NOT IN (SELECT FlightID FROM Bookings);

-- Q14
SELECT * FROM Passengers WHERE PassportNo LIKE 'M%';

-- Q15
SELECT B.BookingID, P.Name, F.Source, F.Destination
FROM Bookings B
JOIN Passengers P ON B.PassengerID=P.PassengerID
JOIN Flights F ON B.FlightID=F.FlightID;

-- Q16
SELECT * FROM Payments ORDER BY Amount DESC LIMIT 5;

-- Q17
SELECT FlightID, COUNT(*) FROM Bookings GROUP BY FlightID;

-- Q18
SELECT * FROM Flights WHERE ArrivalTime < '10:00:00';

-- Q19
SELECT F.FlightID, A.AirlineName
FROM Flights F JOIN Airlines A
ON F.AirlineID=A.AirlineID;

-- Q20
SELECT PassengerID, BookingDate, COUNT(*)
FROM Bookings
GROUP BY PassengerID, BookingDate
HAVING COUNT(*) > 1;

-- Q21
SELECT Method, SUM(Amount) FROM Payments GROUP BY Method;

-- Q22
SELECT * FROM Bookings
WHERE BookingDate >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- Q23
SELECT * FROM Flights WHERE Price BETWEEN 5000 AND 10000;

-- Q24
SELECT * FROM Passengers WHERE DOB > '2000-01-01';

-- Q25
SELECT * FROM Airlines
WHERE AirlineID NOT IN (SELECT AirlineID FROM Flights);


-- SET 5 HOTEL MANAGEMENT SYSTEM----

CREATE DATABASE Set5_Hotel;
USE Set5_Hotel;

CREATE TABLE Hotels(
HotelID INT PRIMARY KEY,
HotelName VARCHAR(50),
Location VARCHAR(50),
Rating DECIMAL(2,1)
);

CREATE TABLE Rooms(
RoomID INT PRIMARY KEY,
HotelID INT,
RoomType VARCHAR(50),
PricePerNight INT,
Availability VARCHAR(20),
FOREIGN KEY (HotelID) REFERENCES Hotels(HotelID)
);

CREATE TABLE Guests(
GuestID INT PRIMARY KEY,
Name VARCHAR(50),
Phone VARCHAR(15),
Email VARCHAR(50),
Address VARCHAR(100)
);

CREATE TABLE Reservations(
ReservationID INT PRIMARY KEY,
RoomID INT,
GuestID INT,
CheckInDate DATE,
CheckOutDate DATE,
Status VARCHAR(20),
FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID),
FOREIGN KEY (GuestID) REFERENCES Guests(GuestID)
);

CREATE TABLE Payments(
PaymentID INT PRIMARY KEY,
ReservationID INT,
Amount INT,
PaymentDate DATE,
Method VARCHAR(20),
FOREIGN KEY (ReservationID) REFERENCES Reservations(ReservationID)
);

INSERT INTO Hotels VALUES
(1,'Taj','Mumbai',4.5),
(2,'Oberoi','Delhi',4.7),
(3,'Leela','Bangalore',4.6),
(4,'ITC','Chennai',4.3),
(5,'Hyatt','Delhi',4.2);

INSERT INTO Rooms VALUES
(1,1,'Suite',5000,'Available'),
(2,1,'Deluxe',3000,'Occupied'),
(3,2,'Suite',6000,'Available'),
(4,3,'Standard',2000,'Available'),
(5,4,'Deluxe',3500,'Occupied');

INSERT INTO Guests VALUES
(1,'Amit','98','a@gmail.com','Mumbai'),
(2,'Sneha','99','s@gmail.com','Delhi'),
(3,'Ravi','97','r@gmail.com','Pune'),
(4,'Anjali','96','an@gmail.com','Mumbai'),
(5,'Raj','95','r2@gmail.com','Delhi');

INSERT INTO Reservations VALUES
(1,1,1,'2026-03-10','2026-03-15','Checked-In'),
(2,2,2,'2026-03-12','2026-03-14','Checked-Out'),
(3,3,3,'2026-03-15','2026-03-20','Booked'),
(4,4,4,'2026-03-16','2026-03-18','Checked-In'),
(5,5,1,'2026-03-17','2026-03-19','Booked');

INSERT INTO Payments VALUES
(1,1,25000,'2026-03-10','Card'),
(2,2,6000,'2026-03-12','UPI'),
(3,3,30000,'2026-03-15','Cash'),
(4,4,4000,'2026-03-16','Card'),
(5,5,7000,'2026-03-17','UPI');


-- Q1
SELECT * FROM Hotels WHERE Location='Mumbai';

-- Q2
SELECT * FROM Rooms WHERE PricePerNight > 3000;

-- Q3
SELECT * FROM Rooms WHERE HotelID=1 AND Availability='Available';

-- Q4
SELECT G.* FROM Guests G
JOIN Reservations R ON G.GuestID=R.GuestID
JOIN Rooms Ro ON R.RoomID=Ro.RoomID
WHERE Ro.HotelID=1;

-- Q5
SELECT * FROM Reservations WHERE Status='Checked-In';

-- Q6
SELECT HotelID, RoomType, COUNT(*) FROM Rooms GROUP BY HotelID, RoomType;

-- Q7
SELECT GuestID, DATEDIFF(CheckOutDate, CheckInDate) AS Nights
FROM Reservations
HAVING Nights > 5;

-- Q8
SELECT * FROM Rooms ORDER BY PricePerNight DESC LIMIT 3;

-- Q9
SELECT * FROM Reservations
WHERE CheckInDate >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- Q10
SELECT GuestID, COUNT(*) FROM Reservations
GROUP BY GuestID HAVING COUNT(*) > 2;

-- Q11
SELECT HotelID, AVG(PricePerNight)
FROM Rooms GROUP BY HotelID HAVING AVG(PricePerNight) > 4000;

-- Q12
SELECT * FROM Guests WHERE Address='Mumbai';

-- Q13
SELECT * FROM Hotels
WHERE HotelID NOT IN (SELECT HotelID FROM Rooms);

-- Q14
SELECT G.Name, H.HotelName, Ro.RoomType
FROM Reservations R
JOIN Guests G ON R.GuestID=G.GuestID
JOIN Rooms Ro ON R.RoomID=Ro.RoomID
JOIN Hotels H ON Ro.HotelID=H.HotelID;

-- Q15
SELECT H.HotelName, SUM(P.Amount)
FROM Payments P
JOIN Reservations R ON P.ReservationID=R.ReservationID
JOIN Rooms Ro ON R.RoomID=Ro.RoomID
JOIN Hotels H ON Ro.HotelID=H.HotelID
GROUP BY H.HotelName;

-- Q16
SELECT * FROM Reservations
WHERE CheckOutDate < CheckInDate;

-- Q17
SELECT DISTINCT Method FROM Payments;

-- Q18
SELECT * FROM Guests
WHERE GuestID NOT IN (
SELECT GuestID FROM Reservations R
JOIN Payments P ON R.ReservationID=P.ReservationID
);

-- Q19
SELECT * FROM Reservations ORDER BY CheckInDate;

-- Q20
SELECT * FROM Hotels WHERE Rating > 4;

-- Q21
SELECT G.* FROM Guests G
JOIN Reservations R ON G.GuestID=R.GuestID
JOIN Rooms Ro ON R.RoomID=Ro.RoomID
WHERE Ro.RoomType='Suite';

-- Q22
SELECT Ro.* FROM Rooms Ro
JOIN Hotels H ON Ro.HotelID=H.HotelID
WHERE H.Location='Delhi' AND Ro.Availability='Available';

-- Q23
SELECT GuestID, SUM(DATEDIFF(CheckOutDate, CheckInDate)) AS TotalNights
FROM Reservations GROUP BY GuestID;

-- Q24
SELECT * FROM Reservations R1, Reservations R2
WHERE R1.RoomID=R2.RoomID
AND R1.ReservationID <> R2.ReservationID
AND R1.CheckInDate < R2.CheckOutDate
AND R2.CheckInDate < R1.CheckOutDate;

-- Q25
SELECT DISTINCT Location FROM Hotels;


-- SET 6 LIBRARY MANAGEMENT SYSTEM---

CREATE DATABASE Set6_Library;
USE Set6_Library;

CREATE TABLE Authors(
AuthorID INT PRIMARY KEY,
Name VARCHAR(50),
Nationality VARCHAR(50)
);

CREATE TABLE Books(
BookID INT PRIMARY KEY,
Title VARCHAR(100),
AuthorID INT,
Category VARCHAR(50),
Price INT,
Stock INT,
FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Members(
MemberID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
Phone VARCHAR(15),
Address VARCHAR(100)
);

CREATE TABLE Loans(
LoanID INT PRIMARY KEY,
BookID INT,
MemberID INT,
IssueDate DATE,
ReturnDate DATE,
Status VARCHAR(20),
FOREIGN KEY (BookID) REFERENCES Books(BookID),
FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

CREATE TABLE Fines(
FineID INT PRIMARY KEY,
LoanID INT,
Amount INT,
PaymentStatus VARCHAR(20),
FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

INSERT INTO Authors VALUES
(1,'Author1','India'),
(2,'Author2','USA'),
(3,'Author3','UK'),
(4,'Author4','India'),
(5,'Author5','India');

INSERT INTO Books VALUES
(1,'Sci-Fi Book',1,'Science Fiction',300,3),
(2,'History Book',2,'History',500,10),
(3,'Math Book',3,'Education',250,2),
(4,'Physics Book',4,'Science',450,8),
(5,'Story Book',5,'Fiction',200,6);

INSERT INTO Members VALUES
(1,'Amit','a@gmail.com','98','Mumbai'),
(2,'Sneha','s@gmail.com','99','Delhi'),
(3,'Ravi','r@gmail.com','97','Pune'),
(4,'Anjali','an@gmail.com','96','Mumbai'),
(5,'Raj','r2@gmail.com','95','Delhi');

INSERT INTO Loans VALUES
(1,1,1,'2026-03-01','2026-03-10','Returned'),
(2,2,2,'2026-03-05','2026-03-15','Pending'),
(3,3,3,'2026-03-07','2026-03-20','Pending'),
(4,1,2,'2026-03-10','2026-03-18','Returned'),
(5,4,4,'2026-03-12','2026-03-25','Pending');

INSERT INTO Fines VALUES
(1,2,100,'Unpaid'),
(2,3,150,'Paid'),
(3,5,200,'Unpaid'),
(4,1,50,'Paid'),
(5,4,75,'Paid');

-- Q1
SELECT * FROM Books WHERE Category='Science Fiction';

-- Q2
SELECT * FROM Books WHERE Stock < 5;

-- Q3
SELECT M.* FROM Members M
JOIN Loans L ON M.MemberID=L.MemberID
WHERE L.Status='Pending' AND L.ReturnDate < CURDATE();

-- Q4
SELECT * FROM Books ORDER BY Price DESC LIMIT 3;

-- Q5
SELECT * FROM Authors WHERE Nationality='India';

-- Q6
SELECT B.* FROM Books B
JOIN Authors A ON B.AuthorID=A.AuthorID
WHERE A.Name='Author1';

-- Q7
SELECT Category, COUNT(*) FROM Books GROUP BY Category;

-- Q8
SELECT MemberID, COUNT(*) FROM Loans
GROUP BY MemberID HAVING COUNT(*) > 5;

-- Q9
SELECT * FROM Loans WHERE Status='Returned';

-- Q10
SELECT * FROM Members
WHERE MemberID NOT IN (SELECT MemberID FROM Loans);

-- Q11
SELECT * FROM Fines WHERE PaymentStatus='Unpaid';

-- Q12
SELECT M.MemberID, SUM(F.Amount)
FROM Members M
JOIN Loans L ON M.MemberID=L.MemberID
JOIN Fines F ON L.LoanID=F.LoanID
WHERE F.PaymentStatus='Paid'
GROUP BY M.MemberID;

-- Q13
SELECT * FROM Loans
WHERE IssueDate >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- Q14
SELECT DISTINCT M.*
FROM Members M
JOIN Loans L ON M.MemberID=L.MemberID
JOIN Books B ON L.BookID=B.BookID
WHERE B.Category='Science';

-- Q15
SELECT AuthorID, COUNT(*) FROM Books
GROUP BY AuthorID HAVING COUNT(*) > 3;

-- Q16
SELECT * FROM Books WHERE Price BETWEEN 200 AND 500;

-- Q17
SELECT AVG(Amount) FROM Fines;

-- Q18
SELECT * FROM Members WHERE Phone LIKE '9%';

-- Q19
SELECT L.LoanID, B.Title, M.Name
FROM Loans L
JOIN Books B ON L.BookID=B.BookID
JOIN Members M ON L.MemberID=M.MemberID;

-- Q20
SELECT * FROM Books WHERE Title LIKE '%History%';

-- Q21
SELECT MemberID
FROM Loans L
JOIN Fines F ON L.LoanID=F.LoanID
WHERE F.PaymentStatus='Unpaid'
GROUP BY MemberID HAVING COUNT(*) > 1;

-- Q22
SELECT * FROM Books
WHERE BookID NOT IN (SELECT BookID FROM Loans);

-- Q23
SELECT BookID, COUNT(*) FROM Loans
GROUP BY BookID ORDER BY COUNT(*) DESC LIMIT 1;

-- Q24
SELECT MemberID, COUNT(*) FROM Loans
GROUP BY MemberID ORDER BY COUNT(*) DESC LIMIT 5;

-- Q25
SELECT DISTINCT Category FROM Books;


-- SET 7 INVENTORY MANAGEMENT SYSTEM--

CREATE DATABASE Set7_Inventory;
USE Set7_Inventory;

CREATE TABLE Categories(
CategoryID INT PRIMARY KEY,
CategoryName VARCHAR(50)
);

CREATE TABLE Suppliers(
SupplierID INT PRIMARY KEY,
SupplierName VARCHAR(50),
Contact VARCHAR(20),
City VARCHAR(50)
);

CREATE TABLE Products(
ProductID INT PRIMARY KEY,
ProductName VARCHAR(50),
CategoryID INT,
SupplierID INT,
Price INT,
Stock INT,
FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Purchases(
PurchaseID INT PRIMARY KEY,
ProductID INT,
Quantity INT,
PurchaseDate DATE,
SupplierID INT,
FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Sales(
SaleID INT PRIMARY KEY,
ProductID INT,
Quantity INT,
SaleDate DATE,
CustomerName VARCHAR(50),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Groceries'),
(4,'Furniture'),
(5,'Stationery');

INSERT INTO Suppliers VALUES
(1,'SupplierA','98','Delhi'),
(2,'SupplierB','99','Mumbai'),
(3,'SupplierC','97','Pune'),
(4,'SupplierD','96','Delhi'),
(5,'SupplierE','95','Bangalore');

INSERT INTO Products VALUES
(1,'Laptop',1,1,50000,5),
(2,'Shirt',2,2,2000,20),
(3,'Rice',3,3,500,50),
(4,'Chair',4,4,3000,8),
(5,'Notebook',5,5,100,100);

INSERT INTO Purchases VALUES
(1,1,2,'2026-03-01',1),
(2,2,10,'2026-03-02',2),
(3,3,30,'2026-03-03',3),
(4,4,5,'2026-03-04',4),
(5,5,50,'2026-03-05',5);

INSERT INTO Sales VALUES
(1,1,1,'2026-03-10','Amit'),
(2,2,5,'2026-03-11','Sneha'),
(3,3,20,'2026-03-12','Ravi'),
(4,4,2,'2026-03-13','Anjali'),
(5,5,30,'2026-03-14','Raj');

-- Q1
SELECT * FROM Products WHERE Stock < 10;

-- Q2
SELECT * FROM Products ORDER BY Price DESC LIMIT 5;

-- Q3
SELECT * FROM Suppliers WHERE City='Delhi';

-- Q4
SELECT P.* FROM Products P
JOIN Suppliers S ON P.SupplierID=S.SupplierID
WHERE S.SupplierName='SupplierA';

-- Q5
SELECT CategoryID, COUNT(*) FROM Products GROUP BY CategoryID;

-- Q6
SELECT ProductID, SUM(Quantity) FROM Purchases
GROUP BY ProductID;

-- Q7
SELECT * FROM Products
WHERE ProductID NOT IN (SELECT ProductID FROM Sales);

-- Q8
SELECT * FROM Sales
WHERE SaleDate >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- Q9
SELECT ProductID, SUM(Quantity) FROM Sales
GROUP BY ProductID HAVING SUM(Quantity) > 50;

-- Q10
SELECT SupplierID, COUNT(*) FROM Purchases
GROUP BY SupplierID HAVING COUNT(*) > 5;

-- Q11
SELECT CategoryID, AVG(Price) FROM Products GROUP BY CategoryID;

-- Q12
SELECT ProductID, SUM(Quantity) FROM Sales
GROUP BY ProductID ORDER BY SUM(Quantity) DESC LIMIT 1;

-- Q13
SELECT * FROM Categories
WHERE CategoryID NOT IN (SELECT CategoryID FROM Products);

-- Q14
SELECT S.SaleID, P.ProductName
FROM Sales S JOIN Products P
ON S.ProductID=P.ProductID;

-- Q15
SELECT Pu.PurchaseID, S.SupplierName
FROM Purchases Pu JOIN Suppliers S
ON Pu.SupplierID=S.SupplierID;

-- Q16
SELECT * FROM Suppliers
WHERE SupplierID NOT IN (SELECT SupplierID FROM Purchases);

-- Q17
SELECT ProductID, MAX(PurchaseDate)
FROM Purchases GROUP BY ProductID;

-- Q18
SELECT CustomerName, COUNT(*) FROM Sales
GROUP BY CustomerName HAVING COUNT(*) > 3;

-- Q19
SELECT SUM(Price * Stock) AS TotalStockValue FROM Products;

-- Q20
SELECT * FROM Products ORDER BY Stock DESC LIMIT 1;

-- Q21
SELECT CustomerName, SUM(Quantity)
FROM Sales GROUP BY CustomerName;

-- Q22
SELECT CustomerName, SUM(Quantity * P.Price) AS SalesValue
FROM Sales S JOIN Products P
ON S.ProductID=P.ProductID
GROUP BY CustomerName ORDER BY SalesValue DESC LIMIT 3;

-- Q23
SELECT MONTH(SaleDate), SUM(Quantity)
FROM Sales GROUP BY MONTH(SaleDate);

-- Q24
SELECT * FROM Products
WHERE ProductID IN (SELECT ProductID FROM Purchases)
AND ProductID NOT IN (SELECT ProductID FROM Sales);

-- Q25
SELECT SupplierID
FROM Products GROUP BY SupplierID
HAVING COUNT(DISTINCT CategoryID) > 1;



-- SET 8 ONLINE FOOD DELIVERY SYSTEM---

CREATE DATABASE Set8_FoodDelivery;
USE Set8_FoodDelivery;

CREATE TABLE Restaurants(
RestaurantID INT PRIMARY KEY,
Name VARCHAR(50),
City VARCHAR(50),
Rating DECIMAL(2,1)
);

CREATE TABLE MenuItems(
MenuItemID INT PRIMARY KEY,
RestaurantID INT,
ItemName VARCHAR(50),
Price INT,
Category VARCHAR(50),
FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
Name VARCHAR(50),
Phone VARCHAR(15),
Address VARCHAR(100)
);

CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
CustomerID INT,
RestaurantID INT,
OrderDate DATE,
Status VARCHAR(20),
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE DeliveryAgents(
AgentID INT PRIMARY KEY,
Name VARCHAR(50),
Phone VARCHAR(15),
VehicleNo VARCHAR(20)
);



INSERT INTO Restaurants VALUES
(1,'Dominos','Bangalore',4.5),
(2,'KFC','Mumbai',4.2),
(3,'McDonalds','Delhi',4.3),
(4,'Pizza Hut','Bangalore',4.4),
(5,'Subway','Pune',4.1);

INSERT INTO MenuItems VALUES
(1,1,'Pizza',300,'Fast Food'),
(2,2,'Chicken Bucket',500,'Fast Food'),
(3,3,'Burger',200,'Fast Food'),
(4,4,'Pasta',350,'Italian'),
(5,5,'Sandwich',150,'Healthy');

INSERT INTO Customers VALUES
(1,'Amit','98','Mumbai'),
(2,'Sneha','99','Delhi'),
(3,'Ravi','97','Pune'),
(4,'Anjali','96','Bangalore'),
(5,'Raj','95','Delhi');

INSERT INTO Orders VALUES
(1,1,1,CURDATE(),'Delivered'),
(2,2,2,'2026-03-10','Cancelled'),
(3,3,3,'2026-03-12','Delivered'),
(4,4,1,'2026-03-15','Pending'),
(5,1,2,'2026-03-16','Delivered');

INSERT INTO DeliveryAgents VALUES
(1,'AgentA','9001','MH01'),
(2,'AgentB','9002','MH02'),
(3,'AgentC','9003','MH03'),
(4,'AgentD','9004','MH04'),
(5,'AgentE','9005','MH05');



-- Q1
SELECT * FROM Restaurants WHERE City='Bangalore';

-- Q2
SELECT * FROM MenuItems WHERE Price > 300;

-- Q3
SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- Q4
SELECT * FROM Restaurants ORDER BY Rating DESC LIMIT 5;

-- Q5
SELECT * FROM Customers WHERE Address='Mumbai';

-- Q6
SELECT * FROM Orders WHERE Status='Delivered';

-- Q7
SELECT RestaurantID, COUNT(*) FROM MenuItems GROUP BY RestaurantID;

-- Q8
SELECT CustomerID, COUNT(DISTINCT RestaurantID)
FROM Orders GROUP BY CustomerID HAVING COUNT(*) > 3;

-- Q9
SELECT RestaurantID, MAX(Price)
FROM MenuItems GROUP BY RestaurantID;

-- Q10
SELECT AgentID FROM DeliveryAgents
GROUP BY AgentID HAVING COUNT(*) > 10;

-- Q11
SELECT Category, AVG(Price)
FROM MenuItems GROUP BY Category;

-- Q12
SELECT * FROM Restaurants
WHERE RestaurantID NOT IN (SELECT RestaurantID FROM Orders);

-- Q13
SELECT O.OrderID, C.Name, R.Name
FROM Orders O
JOIN Customers C ON O.CustomerID=C.CustomerID
JOIN Restaurants R ON O.RestaurantID=R.RestaurantID;

-- Q14
SELECT CustomerID, ItemName, COUNT(*)
FROM Orders O
JOIN MenuItems M ON O.RestaurantID=M.RestaurantID
GROUP BY CustomerID, ItemName HAVING COUNT(*) > 1;

-- Q15
SELECT AgentID, COUNT(*) 
FROM DeliveryAgents GROUP BY AgentID
ORDER BY COUNT(*) DESC LIMIT 1;

-- Q16
SELECT * FROM Orders WHERE Status='Cancelled';

-- Q17
SELECT * FROM Restaurants
WHERE RestaurantID IN (
SELECT RestaurantID FROM MenuItems WHERE ItemName='Pizza'
);

-- Q18
SELECT ItemName, COUNT(*)
FROM MenuItems GROUP BY ItemName
ORDER BY COUNT(*) DESC LIMIT 1;

-- Q19
SELECT CustomerID, COUNT(*) 
FROM Orders GROUP BY CustomerID
ORDER BY COUNT(*) DESC LIMIT 3;

-- Q20
SELECT * FROM Orders ORDER BY OrderDate;

-- Q21
SELECT * FROM Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM Orders);

-- Q22
SELECT * FROM MenuItems WHERE Category='Dessert';

-- Q23
SELECT * FROM Orders WHERE OrderID=1;

-- Q24
SELECT OrderDate, COUNT(*) FROM Orders GROUP BY OrderDate;

-- Q25
SELECT RestaurantID
FROM MenuItems GROUP BY RestaurantID
HAVING COUNT(DISTINCT Category) > 1;



-- set 9 CINEMA TICKET BOOKING SYSTEM---

CREATE DATABASE Set9_Cinema;
USE Set9_Cinema;

CREATE TABLE Movies(
MovieID INT PRIMARY KEY,
Title VARCHAR(50),
Genre VARCHAR(50),
Language VARCHAR(50),
Duration INT,
ReleaseDate DATE
);

CREATE TABLE Screens(
ScreenID INT PRIMARY KEY,
ScreenName VARCHAR(50),
Capacity INT
);

CREATE TABLE Showtimes(
ShowID INT PRIMARY KEY,
MovieID INT,
ScreenID INT,
ShowDate DATE,
ShowTime TIME,
Price INT,
FOREIGN KEY (MovieID) REFERENCES Movies(MovieID),
FOREIGN KEY (ScreenID) REFERENCES Screens(ScreenID)
);

CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
Phone VARCHAR(15)
);

CREATE TABLE Tickets(
TicketID INT PRIMARY KEY,
ShowID INT,
CustomerID INT,
SeatNo VARCHAR(10),
BookingDate DATE,
Status VARCHAR(20),
FOREIGN KEY (ShowID) REFERENCES Showtimes(ShowID),
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Movies VALUES
(1,'MovieA','Action','Hindi',150,'2021-01-01'),
(2,'MovieB','Comedy','English',120,'2019-02-02'),
(3,'MovieC','Drama','Hindi',140,'2022-03-03'),
(4,'MovieD','Action','English',160,'2023-04-04'),
(5,'MovieE','Horror','Hindi',130,'2020-05-05');

INSERT INTO Screens VALUES
(1,'Screen1',100),
(2,'Screen2',150),
(3,'Screen3',120),
(4,'Screen4',200),
(5,'Screen5',180);

INSERT INTO Showtimes VALUES
(1,1,1,CURDATE(),'10:00:00',200),
(2,2,2,'2026-03-10','14:00:00',250),
(3,3,3,'2026-03-12','18:00:00',300),
(4,4,1,'2026-03-15','20:00:00',350),
(5,5,2,'2026-03-16','09:00:00',180);

INSERT INTO Customers VALUES
(1,'Amit','a@gmail.com','98'),
(2,'Sneha','s@gmail.com','99'),
(3,'Ravi','r@gmail.com','97'),
(4,'Anjali','an@gmail.com','96'),
(5,'Raj','r2@gmail.com','95');

INSERT INTO Tickets VALUES
(1,1,1,'A1',CURDATE(),'Booked'),
(2,2,2,'B2','2026-03-10','Cancelled'),
(3,3,3,'C3','2026-03-12','Booked'),
(4,4,1,'D4','2026-03-15','Booked'),
(5,5,4,'E5','2026-03-16','Booked');


-- Q1
SELECT * FROM Movies WHERE Genre='Action';

-- Q2
SELECT * FROM Movies WHERE ReleaseDate > '2020-01-01';

-- Q3
SELECT * FROM Showtimes WHERE ShowDate = CURDATE();

-- Q4
SELECT * FROM Showtimes ORDER BY Price DESC LIMIT 3;

-- Q5
SELECT ShowID, COUNT(*) FROM Tickets GROUP BY ShowID;

-- Q6
SELECT CustomerID, COUNT(*) FROM Tickets
GROUP BY CustomerID HAVING COUNT(*) > 5;

-- Q7
SELECT S.ScreenID, (S.Capacity - COUNT(T.TicketID)) AS AvailableSeats
FROM Screens S
JOIN Showtimes ST ON S.ScreenID=ST.ScreenID
LEFT JOIN Tickets T ON ST.ShowID=T.ShowID
GROUP BY S.ScreenID, S.Capacity;

-- Q8
SELECT C.* FROM Customers C
JOIN Tickets T ON C.CustomerID=T.CustomerID
JOIN Showtimes ST ON T.ShowID=ST.ShowID
JOIN Movies M ON ST.MovieID=M.MovieID
WHERE M.Title='MovieA';

-- Q9
SELECT * FROM Movies
WHERE MovieID NOT IN (SELECT MovieID FROM Showtimes);

-- Q10
SELECT T.TicketID, C.Name, M.Title
FROM Tickets T
JOIN Customers C ON T.CustomerID=C.CustomerID
JOIN Showtimes ST ON T.ShowID=ST.ShowID
JOIN Movies M ON ST.MovieID=M.MovieID;

-- Q11
SELECT * FROM Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM Tickets);

-- Q12
SELECT ShowDate, COUNT(*) FROM Tickets
GROUP BY ShowDate;

-- Q13
SELECT * FROM Movies WHERE Duration > 120;

-- Q14
SELECT MovieID, COUNT(*) FROM Showtimes
GROUP BY MovieID ORDER BY COUNT(*) DESC LIMIT 1;

-- Q15
SELECT CustomerID, COUNT(*) FROM Tickets
GROUP BY CustomerID ORDER BY COUNT(*) DESC LIMIT 5;

-- Q16
SELECT * FROM Tickets WHERE Status='Cancelled';

-- Q17
SELECT * FROM Showtimes WHERE ScreenID=1;

-- Q18
SELECT Genre, AVG(Price)
FROM Movies M JOIN Showtimes S
ON M.MovieID=S.MovieID
GROUP BY Genre;

-- Q19
SELECT * FROM Movies WHERE Language='Hindi';

-- Q20
SELECT * FROM Showtimes
WHERE ShowDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- Q21
SELECT CustomerID FROM Tickets
GROUP BY CustomerID HAVING COUNT(DISTINCT ShowID) > 1;

-- Q22
SELECT MovieID, MIN(ShowTime)
FROM Showtimes GROUP BY MovieID;

-- Q23
SELECT MovieID FROM Showtimes
GROUP BY MovieID HAVING COUNT(DISTINCT ScreenID) > 1;

-- Q24
SELECT MONTH(BookingDate), COUNT(*)
FROM Tickets GROUP BY MONTH(BookingDate);

-- Q25
SELECT MovieID, COUNT(*) FROM Showtimes
GROUP BY MovieID HAVING COUNT(*) > 10;


-- SET 10 – E-LEARNING PLATFORM---

CREATE DATABASE Set10_ELearning;
USE Set10_ELearning;

CREATE TABLE Courses(
CourseID INT PRIMARY KEY,
Title VARCHAR(100),
Category VARCHAR(50),
DurationWeeks INT,
Price INT
);

CREATE TABLE Instructors(
InstructorID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
Specialty VARCHAR(50)
);

CREATE TABLE Students(
StudentID INT PRIMARY KEY,
Name VARCHAR(50),
Email VARCHAR(50),
City VARCHAR(50)
);

CREATE TABLE Enrollments(
EnrollmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT,
EnrollDate DATE,
Status VARCHAR(20),
FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Assignments(
AssignmentID INT PRIMARY KEY,
CourseID INT,
Title VARCHAR(100),
DueDate DATE,
MaxMarks INT,
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);



INSERT INTO Courses VALUES
(1,'Data Science','Data Science',10,10000),
(2,'Python Basics','Programming',6,5000),
(3,'AI Fundamentals','AI',8,12000),
(4,'Web Development','Development',12,8000),
(5,'Machine Learning','AI',10,15000);

INSERT INTO Instructors VALUES
(1,'Instructor A','a@edu.com','Python'),
(2,'Instructor B','b@edu.com','AI'),
(3,'Instructor C','c@edu.com','Web'),
(4,'Instructor D','d@edu.com','Data Science'),
(5,'Instructor E','e@edu.com','ML');

INSERT INTO Students VALUES
(1,'Amit','a@gmail.com','Mumbai'),
(2,'Sneha','s@gmail.com','Delhi'),
(3,'Ravi','r@gmail.com','Pune'),
(4,'Anjali','an@gmail.com','Mumbai'),
(5,'Raj','r2@gmail.com','Delhi');

INSERT INTO Enrollments VALUES
(1,1,1,CURDATE(),'Completed'),
(2,2,2,'2026-03-10','Active'),
(3,3,3,'2026-03-12','Active'),
(4,4,1,'2026-03-15','Completed'),
(5,5,2,'2026-03-16','Active');

INSERT INTO Assignments VALUES
(1,1,'DS Assignment','2026-03-25',100),
(2,2,'Python Task','2026-03-20',100),
(3,3,'AI Project','2026-03-30',100),
(4,4,'Web Task','2026-03-22',100),
(5,5,'ML Assignment','2026-03-28',100);


-- Q1
SELECT * FROM Courses WHERE Category='Data Science';

-- Q2
SELECT * FROM Instructors WHERE Specialty='Python';

-- Q3
SELECT * FROM Students WHERE City='Mumbai';

-- Q4
SELECT * FROM Enrollments
WHERE EnrollDate >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- Q5
SELECT * FROM Courses WHERE DurationWeeks > 8;

-- Q6
SELECT * FROM Courses ORDER BY Price DESC LIMIT 3;

-- Q7
SELECT S.* FROM Students S
JOIN Enrollments E ON S.StudentID=E.StudentID
WHERE E.CourseID=1;

-- Q8
SELECT InstructorID, COUNT(*) 
FROM Courses GROUP BY InstructorID HAVING COUNT(*) > 1;

-- Q9
SELECT * FROM Assignments
WHERE DueDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- Q10
SELECT StudentID
FROM Enrollments GROUP BY StudentID
HAVING COUNT(*) = (SELECT COUNT(*) FROM Assignments WHERE CourseID=1);

-- Q11
SELECT CourseID, AVG(MaxMarks) FROM Assignments GROUP BY CourseID;

-- Q12
SELECT * FROM Students
WHERE StudentID NOT IN (SELECT StudentID FROM Enrollments);

-- Q13
SELECT CourseID, COUNT(*) FROM Enrollments GROUP BY CourseID;

-- Q14
SELECT * FROM Instructors
WHERE InstructorID NOT IN (SELECT InstructorID FROM Courses);

-- Q15
SELECT StudentID, COUNT(*) FROM Enrollments
GROUP BY StudentID HAVING COUNT(*) > 3;

-- Q16
SELECT * FROM Courses
WHERE CourseID NOT IN (SELECT CourseID FROM Enrollments);

-- Q17
SELECT CourseID, COUNT(*) FROM Enrollments
GROUP BY CourseID ORDER BY COUNT(*) DESC LIMIT 1;

-- Q18
SELECT CourseID, COUNT(*) FROM Assignments GROUP BY CourseID;

-- Q19
SELECT StudentID FROM Enrollments
WHERE EnrollDate > '2026-03-10';

-- Q20
SELECT C.Title, I.Name
FROM Courses C, Instructors I;

-- Q21
SELECT * FROM Courses WHERE Price < 5000;

-- Q22
SELECT * FROM Courses WHERE Title LIKE '%AI%';

-- Q23
SELECT StudentID
FROM Enrollments
GROUP BY StudentID HAVING COUNT(DISTINCT CourseID) > 1;

-- Q24
SELECT MONTH(EnrollDate), COUNT(*)
FROM Enrollments GROUP BY MONTH(EnrollDate);

-- Q25
SELECT Category, COUNT(DISTINCT CourseID)
FROM Courses GROUP BY Category HAVING COUNT(*) > 1;


