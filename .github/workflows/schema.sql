-- HealthChain Medical Clinics & Leadership Database Schema (SQL)

CREATE TABLE Clinics (
    clinic_id INT PRIMARY KEY AUTO_INCREMENT,
    clinic_name VARCHAR(100) NOT NULL,
    location VARCHAR(150),
    department VARCHAR(100)
);

CREATE TABLE Medical_Leaders (
    leader_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    role_title VARCHAR(100) NOT NULL,
    specialty VARCHAR(100),
    clinic_id INT,
    FOREIGN KEY (clinic_id) REFERENCES Clinics(clinic_id)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    appointment_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Scheduled',
    leader_id INT,
    FOREIGN KEY (leader_id) REFERENCES Medical_Leaders(leader_id)
);

-- Sample Initial Data
INSERT INTO Clinics (clinic_name, location, department) 
VALUES ('HealthChain Main Center', 'Cairo Medical District', 'Executive & General Care');

INSERT INTO Medical_Leaders (full_name, role_title, specialty, clinic_id) 
VALUES ('Dr. Ahmed Hassan', 'Chief Medical Officer', 'Internal Medicine', 1);