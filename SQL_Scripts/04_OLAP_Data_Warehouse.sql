-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT PART2 (1).docx

CREATE DATABASE property_dw;
USE property_dw;
/* Create DIMENSION tables */
CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Day TINYINT,
    Month TINYINT,
    MonthName VARCHAR(20),
    Quarter TINYINT,
    Year SMALLINT
);
CREATE TABLE DimBuilding (
    Building_Key INT AUTO_INCREMENT PRIMARY KEY,
    Building_ID INT,
    Manager_ID INT,
    Address VARCHAR(150)
);
CREATE TABLE DimApartment (
    ApartmentKey INT AUTO_INCREMENT PRIMARY KEY,
    Building_ID INT,
    Apt_No INT,
    Bedroom_Count INT
);
CREATE TABLE DimClient (
    ClientKey INT AUTO_INCREMENT PRIMARY KEY,
    Client_ID INT,
    Client_Name VARCHAR(100)
);
CREATE TABLE DimInspector (
    InspectorKey INT AUTO_INCREMENT PRIMARY KEY,
    Inspector_ID INT,
    Inspector_Name VARCHAR(100)
);
 USE property_dw;
-- FactLease: rentals
CREATE TABLE FactLease (
    Lease_ID              INT,
    Security_Deposit      DECIMAL(10,2),
    NewLeaseFlag          TINYINT,
    EndLeaseFlag          TINYINT,
    Monthly_Rent          DECIMAL(10,2),
    Lease_Duration_Months INT,
    DateKey      INT,
    Building_Key INT,
    ClientKey    INT,
    ApartmentKey INT,
    FOREIGN KEY (DateKey)      REFERENCES DimDate(DateKey),
    FOREIGN KEY (Building_Key) REFERENCES DimBuilding(Building_Key),
    FOREIGN KEY (ClientKey)    REFERENCES DimClient(ClientKey),
    FOREIGN KEY (ApartmentKey) REFERENCES DimApartment(ApartmentKey)
);
-- FactInspection: building inspections
CREATE TABLE FactInspection (
    Inspection_ID   INT,
    InspectionCount INT,
    DaysUntilNext   INT,
    Issues_Found    INT,
    DateKey      INT,
    Building_Key INT,
    InspectorKey INT,
    FOREIGN KEY (DateKey)      REFERENCES DimDate(DateKey),
    FOREIGN KEY (Building_Key) REFERENCES DimBuilding(Building_Key),
    FOREIGN KEY (InspectorKey) REFERENCES DimInspector(InspectorKey)
);
