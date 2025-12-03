CREATE DATABASE CLINIC_QUERIES;
USE CLINIC_QUERIES;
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
    description VARCHAR(200),
    amount DECIMAL(10,2),
    datetime DATETIME
);


INSERT INTO clinics VALUES 
('c1', 'City Clinic', 'Bengaluru', 'Maharashtra', 'India'),
('c2', 'Health Center', 'Delhi', 'Delhi', 'India');

INSERT INTO customer VALUES 
('u1', 'nithin', '9876543210'),
('u2', 'charan', '9876543211');

INSERT INTO clinic_sales VALUES 
('o1', 'u1', 'c1', 24999, '2021-09-23 12:03:22', 'online'),
('o2', 'u2', 'c1', 15000, '2021-09-25 14:20:00', 'walk-in'),
('o3', 'u1', 'c2', 30000, '2021-10-10 10:15:00', 'online');

INSERT INTO expenses VALUES 
('e1', 'c1', 'First-aid supplies', 557, '2021-09-23 07:36:48'),
('e2', 'c1', 'Equipment', 5000, '2021-09-25 09:00:00');