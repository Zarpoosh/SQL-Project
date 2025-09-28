-- ============================
-- سیستم مدیریت بیمارستان (SQLite Version)
-- ============================

-- بیماران
CREATE TABLE Patients (
    id INTEGER PRIMARY KEY,
    full_name TEXT,
    birth_date TEXT,
    gender TEXT CHECK (gender IN ('Male', 'Female')),
    medical_history TEXT
);

INSERT INTO Patients VALUES
(1, 'Ali Rezaei', '1990-05-01', 'Male', 'Diabetes'),
(2, 'Sara Mohammadi', '1985-12-12', 'Female', 'Hypertension'),
(3, 'Mina Ahmadi', '2000-03-22', 'Female', 'Asthma'),
(4, 'Hossein Kiani', '1975-09-15', 'Male', 'Heart Disease'),
(5, 'Reza Karimi', '1995-11-05', 'Male', 'Healthy');

-- پزشکان
CREATE TABLE Doctors (
    id INTEGER PRIMARY KEY,
    name TEXT,
    specialty TEXT,
    work_hours TEXT
);

INSERT INTO Doctors VALUES
(1, 'Dr. Amini', 'Cardiologist', '8am-2pm'),
(2, 'Dr. Jafari', 'Endocrinologist', '9am-1pm'),
(3, 'Dr. Hashemi', 'Neurologist', '10am-4pm'),
(4, 'Dr. Nazari', 'General', '8am-3pm'),
(5, 'Dr. Maleki', 'Dermatologist', '1pm-5pm');

-- داروها
CREATE TABLE Medications (
    id INTEGER PRIMARY KEY,
    name TEXT,
    usage TEXT,
    available INTEGER
);

INSERT INTO Medications VALUES
(1, 'Metformin', 'Used for diabetes', 1),
(2, 'Atorvastatin', 'Cholesterol control', 1),
(3, 'Ventolin', 'Asthma inhaler', 1),
(4, 'Losartan', 'Blood pressure', 0),
(5, 'Omeprazole', 'Stomach issues', 1);

-- نسخه‌ها
CREATE TABLE Prescriptions (
    id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    doctor_id INTEGER,
    medication_id INTEGER,
    prescription_date TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patients(id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id),
    FOREIGN KEY (medication_id) REFERENCES Medications(id)
);

INSERT INTO Prescriptions VALUES
(1, 1, 2, 1, '2025-06-01'),
(2, 2, 4, 4, '2025-06-01'),
(3, 3, 3, 3, '2025-06-02'),
(4, 4, 1, 2, '2025-06-03'),
(5, 5, 5, 5, '2025-06-04');

-- آزمایش‌ها
CREATE TABLE LabTests (
    id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    test_name TEXT,
    test_date TEXT,
    result TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patients(id)
);

INSERT INTO LabTests VALUES
(1, 1, 'Blood Sugar', '2025-05-10', 'High'),
(2, 2, 'Cholesterol', '2025-05-12', 'Normal'),
(3, 3, 'Lung Test', '2025-05-13', 'Low capacity'),
(4, 4, 'ECG', '2025-05-14', 'Abnormal'),
(5, 5, 'Stomach Acid', '2025-05-15', 'Mild');

-- نوبت‌ها
CREATE TABLE Appointments (
    id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    doctor_id INTEGER,
    appointment_date TEXT,
    status TEXT CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (patient_id) REFERENCES Patients(id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id)
);

INSERT INTO Appointments VALUES
(1, 1, 2, '2025-06-10', 'Scheduled'),
(2, 2, 1, '2025-06-11', 'Completed'),
(3, 3, 3, '2025-06-12', 'Scheduled'),
(4, 4, 4, '2025-06-13', 'Cancelled'),
(5, 5, 5, '2025-06-14', 'Scheduled');

-- =============================
-- امکانات اضافه
-- =============================

-- جدول کاربران (کنترل دسترسی)
CREATE TABLE Users (
    id INTEGER PRIMARY KEY,
    username TEXT,
    password TEXT,
    role TEXT CHECK (role IN ('Admin','Doctor','Nurse','Receptionist'))
);

INSERT INTO Users VALUES
(1, 'admin1', 'hashed_pass1', 'Admin'),
(2, 'dr_amini', 'hashed_pass2', 'Doctor'),
(3, 'nurse_sara', 'hashed_pass3', 'Nurse'),
(4, 'recept1', 'hashed_pass4', 'Receptionist');

-- جدول بیمه
CREATE TABLE Insurance (
    id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    company TEXT,
    coverage_percent INTEGER CHECK (coverage_percent BETWEEN 0 AND 100),
    fraud_flag INTEGER DEFAULT 0,
    FOREIGN KEY (patient_id) REFERENCES Patients(id)
);

INSERT INTO Insurance VALUES
(1, 1, 'Asia Insurance', 80, 0),
(2, 2, 'Dana Insurance', 70, 0),
(3, 3, 'Mellat Insurance', 90, 0),
(4, 4, 'Sina Insurance', 50, 1), -- تخلف
(5, 5, 'Iran Insurance', 100, 0);

-- گزارش کارایی پزشکان
SELECT d.name AS doctor_name,
       COUNT(DISTINCT a.patient_id) AS patients_seen,
       COUNT(DISTINCT pr.id) AS prescriptions_written
FROM Doctors d
LEFT JOIN Appointments a ON d.id = a.doctor_id
LEFT JOIN Prescriptions pr ON d.id = pr.doctor_id
GROUP BY d.name;

-- گزارش بیمه بیماران
SELECT pa.full_name,
       i.company,
       i.coverage_percent,
       CASE 
           WHEN i.fraud_flag = 1 THEN 'No Discount (Fraud)'
           ELSE CAST(i.coverage_percent AS TEXT) | '% Discount'
       END AS insurance_status
FROM Patients pa
JOIN Insurance i ON pa.id = i.patient_id;
