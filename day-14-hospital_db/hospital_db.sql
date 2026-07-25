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

INSERT INTO Patients (PatientID, PatientName, Email, Mobile) VALUES
(1, 'Anya Forger', 'anya.forger@example.com', '9876543210'),
(2, 'Hermoine Granger', 'hermoine.granger@example.com', '9123456780'),
(3, 'Draco Malfoy', 'draco.malfoy@example.com', '9988776655'),
(4, 'Becky Blackbell', 'becky.blackbell@example.com', '9876501234'),
(5, 'Mike Wheeler', 'mike.wheeler@example.com', '9001122334');

INSERT INTO Doctors (DoctorID, DoctorName, Specialization) VALUES
(101, 'Dr. Yuri Briar', 'Cardiologist'),
(102, 'Dr. Sirius Black', 'Dermatologist'),
(103, 'Dr. Eddie Munson', 'Orthopedic');

INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate, Status) VALUES
(1001, 1, 101, '2026-07-25', 'Scheduled'),
(1002, 2, 102, '2026-07-26', 'Completed'),
(1003, 3, 103, '2026-07-27', 'Scheduled'),
(1004, 4, 101, '2026-07-28', 'Cancelled'),
(1005, 5, 102, '2026-07-29', 'Scheduled'),
(1006, 1, 103, '2026-07-30', 'Scheduled'),
(1007, 2, 101, '2026-07-31', 'Completed'),
(1008, 3, 102, '2026-08-01', 'Scheduled');

SELECT 
    a.AppointmentID,
    p.PatientName,
    d.DoctorName,
    d.Specialization,
    a.AppointmentDate,
    a.Status
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
ORDER BY a.AppointmentDate;
