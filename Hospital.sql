CREATE DATABASE HospitalManagement;
USE HospitalManagement;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(15),
    Address VARCHAR(100)
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(50),
    Specialization VARCHAR(50),
    Phone VARCHAR(15)
);

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE Billing (
    BillID INT PRIMARY KEY,
    PatientID INT,
    Amount DECIMAL(10,2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

INSERT INTO Patients VALUES
(1,'Arun',25,'Male','9876543210','Chennai'),
(2,'Priya',30,'Female','9876543211','Madurai'),
(3,'Karthik',28,'Male','9876543212','Coimbatore'),
(4,'Divya',35,'Female','9876543213','Salem'),
(5,'Rahul',40,'Male','9876543214','Trichy');

INSERT INTO Doctors VALUES
(101,'Dr.Ravi','Cardiologist','9001112221'),
(102,'Dr.Sneha','Dermatologist','9001112222'),
(103,'Dr.Kumar','Orthopedic','9001112223'),
(104,'Dr.Anita','Pediatrician','9001112224');

INSERT INTO Appointments VALUES
(1,1,101,'2024-01-10'),
(2,2,102,'2024-01-11'),
(3,3,103,'2024-01-12'),
(4,4,104,'2024-01-13'),
(5,5,101,'2024-01-14');

INSERT INTO Billing VALUES
(1,1,2000,'Paid'),
(2,2,1500,'Pending'),
(3,3,3000,'Paid'),
(4,4,2500,'Pending'),
(5,5,4000,'Paid');

--1 Display all patients
SELECT * FROM Patients;

--2 Display all doctors
SELECT * FROM Doctors;

--3 Show patient names and phone numbers
SELECT Name, Phone FROM Patients;

--4 Show doctors with specialization
SELECT Name, Specialization FROM Doctors;

--5 Find female patients
SELECT * FROM Patients WHERE Gender='Female';

--6 Patients above age 30
SELECT * FROM Patients WHERE Age > 30;

--7 Show all appointments
SELECT * FROM Appointments;

--8 Show paid bills
SELECT * FROM Billing WHERE PaymentStatus='Paid';

--9 Count total patients
SELECT COUNT(*) FROM Patients;

--10 Total billing amount
SELECT SUM(Amount) FROM Billing;

--11 Average bill amount
SELECT AVG(Amount) FROM Billing;

--12 Patients sorted by age
SELECT * FROM Patients ORDER BY Age;

--13 Doctors sorted by name
SELECT * FROM Doctors ORDER BY Name;

--14 Patient name with appointment date
SELECT Patients.Name, Appointments.AppointmentDate
FROM Patients
JOIN Appointments
ON Patients.PatientID = Appointments.PatientID;

--15 Patient name with doctor name
SELECT Patients.Name, Doctors.Name AS DoctorName
FROM Appointments
JOIN Patients ON Appointments.PatientID = Patients.PatientID
JOIN Doctors ON Appointments.DoctorID = Doctors.DoctorID;

--16 Pending bills
SELECT * FROM Billing WHERE PaymentStatus='Pending';

--17 Maximum bill amount
SELECT MAX(Amount) FROM Billing;

--18 Minimum bill amount
SELECT MIN(Amount) FROM Billing;

--19 Count appointments per doctor
SELECT DoctorID, COUNT(*)
FROM Appointments
GROUP BY DoctorID;

--20 Patient name with billing amount
SELECT Patients.Name, Billing.Amount
FROM Patients
JOIN Billing
ON Patients.PatientID = Billing.PatientID;

--21 Patients from Chennai
SELECT * FROM Patients WHERE Address='Chennai';

--22 Cardiologist doctors
SELECT * FROM Doctors WHERE Specialization='Cardiologist';

--23 Appointments after Jan 12
SELECT * FROM Appointments WHERE AppointmentDate > '2024-01-12';

--24 Patient names alphabetical order
SELECT Name FROM Patients ORDER BY Name ASC;

--25 Doctor names descending
SELECT Name FROM Doctors ORDER BY Name DESC;

--26 Patients age between 25 and 35
SELECT * FROM Patients WHERE Age BETWEEN 25 AND 35;

--27 Names starting with A
SELECT * FROM Patients WHERE Name LIKE 'A%';

--28 Doctors name ending with a
SELECT * FROM Doctors WHERE Name LIKE '%a';

--29 Distinct specializations
SELECT DISTINCT Specialization FROM Doctors;

--30 Patient name and address
SELECT Name, Address FROM Patients;

--31 Count doctors
SELECT COUNT(*) FROM Doctors;

--32 Highest patient age
SELECT MAX(Age) FROM Patients;

--33 Lowest patient age
SELECT MIN(Age) FROM Patients;

--34 Update phone number
UPDATE Patients
SET Phone='9999999999'
WHERE Name='Arun';

--35 Delete patient record
DELETE FROM Patients
WHERE PatientID=5;

--36 Patient name with appointment date
SELECT Patients.Name, Appointments.AppointmentDate
FROM Patients
INNER JOIN Appointments
ON Patients.PatientID = Appointments.PatientID;

--37 Doctor name and specialization
SELECT Name, Specialization FROM Doctors;

--38 Patient name with payment status
SELECT Patients.Name, Billing.PaymentStatus
FROM Patients
JOIN Billing
ON Patients.PatientID = Billing.PatientID;

--39 Bills greater than 2000
SELECT Patients.Name, Billing.Amount
FROM Patients
JOIN Billing
ON Patients.PatientID = Billing.PatientID
WHERE Billing.Amount > 2000;

--40 Total billing grouped by status
SELECT PaymentStatus, SUM(Amount)
FROM Billing
GROUP BY PaymentStatus;