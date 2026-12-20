-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT Part1.docx
-- Only the seven CREATE TABLE statements documented in the report are included.
-- Other operational tables already existed in the original database.
USE zagitest1;

-- Manager
CREATE TABLE Manager (
    Manager_ID INT PRIMARY KEY,
    Manager_Name VARCHAR(100) NOT NULL,
    Manager_Contact VARCHAR(100),
    Manager_Salary DECIMAL(10,2) CHECK (Manager_Salary > 0)
);

-- Building
CREATE TABLE Building (
    Building_ID INT PRIMARY KEY,
    Manager_ID INT,
    Address VARCHAR(150) NOT NULL,
    FOREIGN KEY (Manager_ID) REFERENCES Manager(Manager_ID)
);

-- Apartment
CREATE TABLE Apartment (
    Building_ID INT,
    Apt_No INT,
    Bedroom_Count INT CHECK (Bedroom_Count >= 0),
    Is_Occupied BIT DEFAULT 0,
    PRIMARY KEY (Building_ID, Apt_No),
    FOREIGN KEY (Building_ID) REFERENCES Building(Building_ID)
);

-- Corporate client
CREATE TABLE Corporate_Client (
    Client_ID INT PRIMARY KEY,
    Client_Name VARCHAR(100) NOT NULL,
    Company_Name VARCHAR(100),
    Company_Phone VARCHAR(15)
);

-- Lease
CREATE TABLE Lease (
    Lease_ID INT PRIMARY KEY,
    Building_ID INT,
    Apt_No INT,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Monthly_Rent DECIMAL(10,2),
    FOREIGN KEY (Building_ID, Apt_No)
        REFERENCES Apartment(Building_ID, Apt_No)
);

-- Resident
CREATE TABLE Resident (
    Resident_ID INT PRIMARY KEY,
    Resident_Name VARCHAR(100) NOT NULL,
    Move_In_Date DATE,
    Resident_Phone VARCHAR(20),
    Lease_ID INT,
    FOREIGN KEY (Lease_ID) REFERENCES Lease(Lease_ID)
);

-- Visitor
CREATE TABLE Visitor (
    Visitor_ID INT PRIMARY KEY,
    Visitor_Name VARCHAR(100) NOT NULL,
    Visit_Date DATE NOT NULL,
    Purpose VARCHAR(50),
    Resident_ID INT,
    FOREIGN KEY (Resident_ID) REFERENCES Resident(Resident_ID)
);
