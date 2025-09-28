-- جدول کاربران با نقش‌های مختلف
CREATE TABLE Users (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    role VARCHAR(50) CHECK (role IN ('Manager', 'Developer', 'Designer', 'Client'))
);

INSERT INTO Users VALUES
(1, 'Ali Karimi', 'Manager'),
(2, 'Sara Ahmadi', 'Developer'),
(3, 'Mina Rostami', 'Designer'),
(4, 'Hossein Tavakoli', 'Client'),
(5, 'Reza Mohammadi', 'Developer');



-- جدول پروژه‌ها
CREATE TABLE Projects (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    goal TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES Users(id)
);


INSERT INTO Projects VALUES
(1, 'Hospital System', 'Developing a hospital management system', '2025-06-01', '2025-09-01', 1),
(2, 'E-commerce Website', 'Building an online shop', '2025-07-01', '2025-10-01', 1),
(3, 'CRM Platform', 'Customer management platform', '2025-06-15', '2025-08-30', 1),
(4, 'Mobile App', 'A cross-platform mobile app', '2025-05-10', '2025-07-20', 1),
(5, 'Portfolio Website', 'Designing a portfolio for a client', '2025-06-20', '2025-07-20', 1);


-- جدول وظایف پروژه
CREATE TABLE Tasks (
    id INT PRIMARY KEY,
    project_id INT,
    title VARCHAR(100),
    description TEXT,
    assigned_to INT,
    status VARCHAR(50) CHECK (status IN ('Pending', 'In Progress', 'Completed')),
    start_date DATE,
    due_date DATE,
    FOREIGN KEY (project_id) REFERENCES Projects(id),
    FOREIGN KEY (assigned_to) REFERENCES Users(id)
);

INSERT INTO Tasks VALUES
(1, 1, 'Database Design', 'Designing tables for hospital system', 2, 'Completed', '2025-06-01', '2025-06-10'),
(2, 1, 'Front-End Setup', 'Create UI for dashboard', 3, 'In Progress', '2025-06-05', '2025-06-15'),
(3, 2, 'Payment Gateway', 'Integrate payment methods', 5, 'Pending', '2025-07-02', '2025-07-12'),
(4, 3, 'Login Module', 'Implement user authentication', 2, 'In Progress', '2025-06-20', '2025-06-30'),
(5, 4, 'App UI Design', 'Design the mobile app interface', 3, 'Pending', '2025-05-12', '2025-05-22');


-- جدول تیکت‌ها
CREATE TABLE Tickets (
    id INT PRIMARY KEY,
    task_id INT,
    submitted_by INT,
    title VARCHAR(100),
    description TEXT,
    status VARCHAR(50) CHECK (status IN ('Open', 'In Review', 'Closed')),
    created_at DATE,
    FOREIGN KEY (task_id) REFERENCES Tasks(id),
    FOREIGN KEY (submitted_by) REFERENCES Users(id)
);

INSERT INTO Tickets VALUES
(1, 1, 4, 'Problem with database', 'Unable to connect to DB in dev mode', 'Open', '2025-06-02'),
(2, 2, 4, 'UI not responsive', 'Dashboard layout breaks on mobile', 'In Review', '2025-06-06'),
(3, 3, 1, 'Missing gateway docs', 'No documentation for payment API', 'Open', '2025-07-03'),
(4, 4, 4, 'Login bug', 'Users can’t reset password', 'Closed', '2025-06-21'),
(5, 5, 1, 'Feedback on design', 'Client needs color palette change', 'Open', '2025-05-13');



-- جدول پیگیری پیشرفت وظایف
CREATE TABLE TaskProgress (
    id INT PRIMARY KEY,
    task_id INT,
    progress_percent INT CHECK (progress_percent BETWEEN 0 AND 100),
    updated_at DATE,
    FOREIGN KEY (task_id) REFERENCES Tasks(id)
);

INSERT INTO TaskProgress VALUES
(1, 1, 100, '2025-06-10'),
(2, 2, 60, '2025-06-12'),
(3, 3, 0, '2025-07-03'),
(4, 4, 45, '2025-06-25'),
(5, 5, 0, '2025-05-13');


-- جدول گزارش مشکلات و اشکال‌یابی
CREATE TABLE Issues (
    id INT PRIMARY KEY,
    task_id INT,
    reported_by INT,
    description TEXT,
    severity VARCHAR(20) CHECK (severity IN ('Low', 'Medium', 'High')),
    status VARCHAR(20) CHECK (status IN ('Unresolved', 'In Progress', 'Resolved')),
    created_at DATE,
    FOREIGN KEY (task_id) REFERENCES Tasks(id),
    FOREIGN KEY (reported_by) REFERENCES Users(id)
);

INSERT INTO Issues VALUES
(1, 1, 2, 'DB connection timeout', 'High', 'Resolved', '2025-06-03'),
(2, 2, 3, 'Broken layout in Safari', 'Medium', 'Unresolved', '2025-06-07'),
(3, 3, 5, 'Gateway test keys invalid', 'High', 'In Progress', '2025-07-04'),
(4, 4, 2, 'Forgot password crash', 'High', 'Resolved', '2025-06-22'),
(5, 5, 3, 'Unclear UX on mobile menu', 'Low', 'Unresolved', '2025-05-14');


-- جدول گزارش‌گیری (برای ثبت خلاصه گزارش‌ها)
CREATE TABLE Reports (
    id INT PRIMARY KEY,
    project_id INT,
    report_title VARCHAR(100),
    content TEXT,
    created_by INT,
    created_at DATE,
    FOREIGN KEY (project_id) REFERENCES Projects(id),
    FOREIGN KEY (created_by) REFERENCES Users(id)
);

INSERT INTO Reports VALUES
(1, 1, 'Progress Report 1', 'Hospital system DB and UI 80% done', 1, '2025-06-12'),
(2, 2, 'Sprint 1 Summary', 'Initial setup completed', 1, '2025-07-05'),
(3, 3, 'Login Issues', 'Login module under test', 1, '2025-06-25'),
(4, 4, 'Design Feedback', 'Client needs UI changes', 1, '2025-05-15'),
(5, 5, 'Weekly Update', 'Portfolio design started', 1, '2025-06-25');
