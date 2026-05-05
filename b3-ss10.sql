CREATE DATABASE b3_ss10;
USE b3_ss10;

-- 1. Tạo bảng Departments (Khoa)
DROP TABLE IF EXISTS Departments;
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- 2. Tạo bảng Patients (Bệnh nhân)
DROP TABLE IF EXISTS Patients;
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT
);

-- 3. Tạo bảng Invoices (Hóa đơn)
DROP TABLE IF EXISTS Invoices;
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- 4. Chèn dữ liệu mẫu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Patients VALUES 
(1, 'Minh Thu', 30, 101),
(2, 'Hong Van', 40, 102),
(3, 'Cao Cường', 25, 103);
INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

-- 5. Tạo View báo cáo tổng hợp theo khoa
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- 6. Kiểm thử SELECT trên View
SELECT * FROM Department_Revenue_View;
/*
Kết quả dự kiến:
| Dept_Name | Total_Patients | Total_Revenue |
| Nội       | 2              | 800.00        |
| Ngoại     | 1              | 1000.00       |
*/
-- 7. Thử UPDATE dữ liệu trực tiếp trên View (sẽ bị từ chối)
UPDATE Department_Revenue_View
SET Total_Revenue = 0
WHERE Dept_Name = 'Nội';