use PlatinumRx;

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME
);

INSERT INTO clinics VALUES
('c1', 'ABC Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'XYZ Clinic', 'Hyderabad', 'Telangana', 'India'),
('c3', 'MediCare', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer VALUES
('u1', 'John', '9876543210'),
('u2', 'Alice', '9123456780'),
('u3', 'Bob', '9988776655');

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 2000, '2021-09-10 10:00:00', 'online'),
('o2', 'u2', 'c1', 3000, '2021-09-12 11:00:00', 'offline'),
('o3', 'u3', 'c2', 5000, '2021-09-15 12:00:00', 'online'),
('o4', 'u1', 'c3', 7000, '2021-10-10 09:00:00', 'online'),
('o5', 'u2', 'c2', 4000, '2021-10-11 14:00:00', 'offline');

INSERT INTO expenses VALUES
('e1', 'c1', 'Rent', 1000, '2021-09-10'),
('e2', 'c1', 'Salary', 1500, '2021-09-12'),
('e3', 'c2', 'Rent', 2000, '2021-09-15'),
('e4', 'c3', 'Equipment', 3000, '2021-10-10'),
('e5', 'c2', 'Salary', 1000, '2021-10-11');

