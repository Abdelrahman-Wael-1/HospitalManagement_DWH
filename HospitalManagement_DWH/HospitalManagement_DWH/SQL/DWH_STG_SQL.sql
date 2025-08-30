CREATE DATABASE HMS_DWH
GO

USE HMS_DWH
GO

CREATE SCHEMA STG
GO


CREATE TABLE STG.Doctors
(
    doctor_id INT PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    specialty NVARCHAR(100) NOT NULL,
    contact_number NVARCHAR(15),
    email NVARCHAR(100),
    available_schedule NVARCHAR(MAX),
    created_at DATETIME,
    create_timestamp DATETIME
);

CREATE TABLE STG.Patients
(
    patient_id INT PRIMARY KEY, 
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')), 
    contact_number NVARCHAR(15),
    address NVARCHAR(255),
    email NVARCHAR(100),
    medical_history NVARCHAR(MAX),
    created_at DATETIME,
    create_timestamp DATETIME
);


CREATE TABLE STG.Departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(100),
    create_timestamp DATETIME
);

CREATE TABLE STG.Medicine
(
    medicine_id INT PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    brand NVARCHAR(50),
    type NVARCHAR(20) CHECK (type IN ('Tablet', 'Capsule', 'Liquid', 'Injection', 'Ointment')),
    dosage NVARCHAR(50),
    stock_quantity INT CHECK (stock_quantity >= 0),
    expiry_date DATE,
    created_at DATETIME,
    create_timestamp DATETIME
);

CREATE TABLE STG.Pharmacy
(
    pharmacy_id INT PRIMARY KEY,
    medicine_id INT,
    patient_id INT,
    quantity INT,
    prescription_date DATE,
    create_timestamp DATETIME
);


CREATE TABLE STG.Appointments
(
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    purpose NVARCHAR(255),
    status NVARCHAR(20) DEFAULT 'Scheduled',
    created_at DATETIME,
    create_timestamp DATETIME
);

CREATE TABLE STG.Conf_Table
(
  table_name		 varchar(30),
  last_extract_date	 datetime
);

INSERT INTO STG.Conf_Table VALUES
	('Doctors', '2025-04-01'),
	('Patients', '2025-04-01'),
	('Appointments', '2025-04-01'),
	('Pharmacy', '2025-04-01'),
	('Medicine', '2025-04-01'),
	('Departments', '2025-04-01');
