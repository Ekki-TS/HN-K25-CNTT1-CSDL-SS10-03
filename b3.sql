CREATE DATABASE IF NOT EXISTS hospitall; 
USE hospitall; 

DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
	Patient_ID INT PRIMARY KEY,
	Full_Name VARCHAR(100),
	Age INT,
	Room_Number INT,
	HIV_Status VARCHAR(50),
	Mental_Health_History VARCHAR(255)
);

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients (Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments (Dept_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History) VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hong Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

INSERT INTO Departments VALUES
(1, 'A'),
(2, 'B');

INSERT INTO Invoices VALUES
(101, 1, 1, 3334.00),
(102, 2, 1, 3433.00),
(103, 3, 2, 3636.00);

SELECT
    p.Patient_ID,
    p.Full_Name,
    d.Dept_Name,
    i.Invoice_ID,
    i.Amount
FROM Patients p
JOIN Invoices i ON p.Patient_ID = i.Patient_ID
JOIN Departments d ON i.Dept_ID = d.Dept_ID;

DROP VIEW IF EXISTS Department_Revenue_View;

CREATE VIEW Department_Revenue_View AS
SELECT
    d.Dept_Name,
    COUNT(i.Patient_ID) AS tongBenhNhan,
    SUM(i.Amount) AS tongDoanhThu
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View; 

-- Loi Error Code: 1288. The target table Department_Revenue_View of the UPDATE is not updatable	

    
    