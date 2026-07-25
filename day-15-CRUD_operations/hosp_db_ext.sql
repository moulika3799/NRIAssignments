CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Mobile VARCHAR(15) NOT NULL
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100) NOT NULL
);

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

INSERT INTO Patients (PatientID, PatientName, Email, Mobile)
VALUES (6, 'Will Byers', 'will.byers@example.com', '9876123450');

INSERT INTO Doctors (DoctorID, DoctorName, Specialization)
VALUES (104, 'Dr. Severus Snape', 'Neurologist');

INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate, Status)
VALUES (1009, 6, 104, '2026-08-02', 'Scheduled');

SELECT * FROM Patients;

SELECT * FROM Doctors;

SELECT * FROM Appointments;

UPDATE Patients SET Mobile = '9123456789' WHERE PatientID = 6;

UPDATE Doctors SET Specialization = 'Pediatrician' WHERE DoctorID = 104;

UPDATE Appointments SET Status = 'Completed' WHERE AppointmentID = 1009;

DELETE FROM Patients WHERE PatientID = 6;

DELETE FROM Doctors WHERE DoctorID = 104;

DELETE FROM Appointments WHERE AppointmentID = 1009;

SELECT * FROM Doctors WHERE Specialization = 'Cardiologist';

SELECT * FROM Appointments WHERE Status = 'Scheduled';

SELECT * FROM Patients ORDER BY PatientName ASC;

SELECT * FROM Appointments ORDER BY AppointmentDate DESC;

SELECT 
    p.PatientName,
    d.DoctorName,
    d.Specialization,
    a.AppointmentDate,
    a.Status
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
ORDER BY a.AppointmentDate;
