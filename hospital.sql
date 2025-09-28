-- ============================
-- سیستم مدیریت بیمارستان
-- ============================



-- ============================
-- جدول بیماران
-- ============================
CREATE TABLE Patients (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    birth_date DATE,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female')),
    medical_history TEXT
);

INSERT INTO Patients VALUES
(1, 'Ali Rezaei', '1990-05-01', 'Male', 'Diabetes'),
(2, 'Sara Mohammadi', '1985-12-12', 'Female', 'Hypertension'),
(3, 'Mina Ahmadi', '2000-03-22', 'Female', 'Asthma'),
(4, 'Hossein Kiani', '1975-09-15', 'Male', 'Heart Disease'),
(5, 'Reza Karimi', '1995-11-05', 'Male', 'Healthy');

-- ============================
-- جدول پزشکان
-- ============================
CREATE TABLE Doctors (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    specialty VARCHAR(50),
    work_hours VARCHAR(100)
);

INSERT INTO Doctors VALUES
(1, 'Dr. Amini', 'Cardiologist', '8am-2pm'),
(2, 'Dr. Jafari', 'Endocrinologist', '9am-1pm'),
(3, 'Dr. Hashemi', 'Neurologist', '10am-4pm'),
(4, 'Dr. Nazari', 'General', '8am-3pm'),
(5, 'Dr. Maleki', 'Dermatologist', '1pm-5pm');

-- ============================
-- جدول داروها
-- ============================
CREATE TABLE Medications (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    usage TEXT,
    available BIT
);

INSERT INTO Medications VALUES
(1, 'Metformin', 'Used for diabetes', 1),
(2, 'Atorvastatin', 'Cholesterol control', 1),
(3, 'Ventolin', 'Asthma inhaler', 1),
(4, 'Losartan', 'Blood pressure', 0),
(5, 'Omeprazole', 'Stomach issues', 1);

-- ============================
-- جدول نسخه‌ها
-- ============================
CREATE TABLE Prescriptions (
    id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    medication_id INT,
    prescription_date DATE,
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

-- ============================
-- جدول آزمایش‌ها
-- ============================
CREATE TABLE LabTests (
    id INT PRIMARY KEY,
    patient_id INT,
    test_name VARCHAR(100),
    test_date DATE,
    result TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patients(id)
);

INSERT INTO LabTests VALUES
(1, 1, 'Blood Sugar', '2025-05-10', 'High'),
(2, 2, 'Cholesterol', '2025-05-12', 'Normal'),
(3, 3, 'Lung Test', '2025-05-13', 'Low capacity'),
(4, 4, 'ECG', '2025-05-14', 'Abnormal'),
(5, 5, 'Stomach Acid', '2025-05-15', 'Mild');

-- ============================
-- جدول نوبت‌ها
-- ============================
CREATE TABLE Appointments (
    id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20) CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (patient_id) REFERENCES Patients(id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id)
);

INSERT INTO Appointments VALUES
(1, 1, 2, '2025-06-10', 'Scheduled'),
(2, 2, 1, '2025-06-11', 'Completed'),
(3, 3, 3, '2025-06-12', 'Scheduled'),
(4, 4, 4, '2025-06-13', 'Cancelled'),
(5, 5, 5, '2025-06-14', 'Scheduled');




--گزارش‌گیری از کارایی پزشکان (چند تا نسخه نوشتن، چند تا بیمار دیدن)
SELECT d.name AS doctor_name,
       COUNT(DISTINCT p.patient_id) AS patients_seen,
       COUNT(DISTINCT pr.id) AS prescriptions_written
FROM Doctors d
LEFT JOIN Appointments p ON d.id = p.doctor_id
LEFT JOIN Prescriptions pr ON d.id = pr.doctor_id
GROUP BY d.name;

--امنیت و کنترل دسترسی (ایجاد جدول کاربران + نقش‌ها)
CREATE TABLE Users (
    id INT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(100),
    role VARCHAR(20) CHECK (role IN ('Admin','Doctor','Nurse','Receptionist'))
);

INSERT INTO Users VALUES
(1, 'admin1', 'hashed_pass1', 'Admin'),
(2, 'dr_amini', 'hashed_pass2', 'Doctor'),
(3, 'nurse_sara', 'hashed_pass3', 'Nurse'),
(4, 'recept1', 'hashed_pass4', 'Receptionist');

--  بیمه برای کاهش هزینه
CREATE TABLE Insurance (
    id INT PRIMARY KEY,
    patient_id INT,
    company VARCHAR(100),
    coverage_percent INT CHECK (coverage_percent BETWEEN 0 AND 100),
    fraud_flag BIT DEFAULT 0,
    FOREIGN KEY (patient_id) REFERENCES Patients(id)
);

INSERT INTO Insurance VALUES
(1, 1, 'Asia Insurance', 80, 0),
(2, 2, 'Dana Insurance', 70, 0),
(3, 3, 'Mellat Insurance', 90, 0),
(4, 4, 'Sina Insurance', 50, 1), -- تخلف
(5, 5, 'Iran Insurance', 100, 0);

-- گزارش بیماران + پوشش بیمه
SELECT pa.full_name,
       i.company,
       i.coverage_percent,
       CASE WHEN i.fraud_flag = 1 THEN 'No Discount (Fraud)'
            ELSE CONCAT(i.coverage_percent, '% Discount')
       END AS insurance_status
FROM Patients pa
JOIN Insurance i ON pa.id = i.patient_id;
