-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT PART2 (1).docx
-- Original logic preserved. Revenue can be duplicated for leases with multiple residents.
-- The occupancy summary counts leased units rather than all apartment stock.

-- Rental summary by building and year
USE property_dw;
CREATE TABLE SummaryLease_BuildingYear (
    Building_ID INT,
    Year SMALLINT,
    Lease_Count INT,
    Total_Lease_Revenue DECIMAL(12,2),
    Avg_Lease_Duration DECIMAL(10,2),
    PRIMARY KEY (Building_ID, Year)
);

INSERT INTO property_dw.SummaryLease_BuildingYear
SELECT
    db.Building_ID,
    dd.Year,
    COUNT(DISTINCT fl.Lease_ID) AS Lease_Count,
    SUM(fl.Monthly_Rent * fl.Lease_Duration_Months) AS Total_Lease_Revenue,
    AVG(fl.Lease_Duration_Months) AS Avg_Lease_Duration
FROM property_dw.FactLease fl
JOIN property_dw.DimBuilding db
      ON fl.Building_Key = db.Building_Key
JOIN property_dw.DimDate dd
      ON fl.DateKey = dd.DateKey
GROUP BY
    db.Building_ID,
    dd.Year
ORDER BY
    dd.Year,
    db.Building_ID;
SELECT *
FROM property_dw.SummaryLease_BuildingYear
ORDER BY Building_ID, Year;

-- Inspection summary by building and year
CREATE TABLE SummaryInspection_BuildingYear (
    Building_ID INT,
    Year SMALLINT,
    Inspection_Count INT,
    Total_Issues INT,
    Avg_Issues_Per_Inspection DECIMAL(10,2),
    Avg_Days_Until_Next DECIMAL(10,2),
    PRIMARY KEY (Building_ID, Year)
);

INSERT INTO SummaryInspection_BuildingYear
SELECT
    db.Building_ID,
    dd.Year,
    COUNT(fi.Inspection_ID) AS Inspection_Count,
    SUM(fi.Issues_Found) AS Total_Issues,
    AVG(fi.Issues_Found) AS Avg_Issues_Per_Inspection,
    AVG(fi.DaysUntilNext) AS Avg_Days_Until_Next
FROM FactInspection fi
JOIN DimBuilding db ON fi.Building_Key = db.Building_Key
JOIN DimDate dd     ON fi.DateKey = dd.DateKey
GROUP BY
    db.Building_ID,
    dd.Year
ORDER BY
    dd.Year, db.Building_ID;
SELECT * FROM property_dw.SummaryInspection_BuildingYear
ORDER BY Building_ID, Year;

-- Rental summary by manager and year
USE property_dw;
DROP TABLE IF EXISTS SummaryLease_ManagerYear;
CREATE TABLE SummaryLease_ManagerYear (
    Manager_ID INT,
    Year SMALLINT,
    Lease_Count INT,
    Total_Lease_Revenue DECIMAL(14,2),
    PRIMARY KEY (Manager_ID, Year)
);

INSERT INTO SummaryLease_ManagerYear
SELECT
    db.Manager_ID,
    dd.Year,
    COUNT(DISTINCT fl.Lease_ID) AS Lease_Count,
    SUM(fl.Monthly_Rent * fl.Lease_Duration_Months) AS Total_Lease_Revenue
FROM property_dw.FactLease fl
JOIN property_dw.DimBuilding db
      ON fl.Building_Key = db.Building_Key
JOIN property_dw.DimDate dd
      ON fl.DateKey = dd.DateKey
GROUP BY
    db.Manager_ID,
    dd.Year
ORDER BY
    dd.Year,
    db.Manager_ID;
SELECT *
FROM property_dw.SummaryLease_ManagerYear
ORDER BY Manager_ID, Year;

-- Occupancy summary by building and year
CREATE TABLE SummaryOccupancy_BuildingYear (
    Building_ID INT,
    Year SMALLINT,
    Total_Units INT,
    Occupied_Units INT,
    Vacant_Units INT,
    Occupancy_Rate DECIMAL(5,2),
    PRIMARY KEY (Building_ID, Year)
);
INSERT INTO SummaryOccupancy_BuildingYear
SELECT
    db.Building_ID,
    dd.Year,
    COUNT(DISTINCT da.ApartmentKey) AS Total_Units,
    COUNT(DISTINCT CASE WHEN fl.NewLeaseFlag = 1 THEN da.ApartmentKey END) AS Occupied_Units,
    COUNT(DISTINCT da.ApartmentKey)
        - COUNT(DISTINCT CASE WHEN fl.NewLeaseFlag = 1 THEN da.ApartmentKey END) AS Vacant_Units,
    ROUND(
        100 * (
            COUNT(DISTINCT CASE WHEN fl.NewLeaseFlag = 1 THEN da.ApartmentKey END)
            / COUNT(DISTINCT da.ApartmentKey)
        ),
        2
    ) AS Occupancy_Rate
FROM property_dw.FactLease fl
JOIN property_dw.DimApartment da
      ON fl.ApartmentKey = da.ApartmentKey
JOIN property_dw.DimBuilding db
      ON fl.Building_Key = db.Building_Key
JOIN property_dw.DimDate dd
      ON fl.DateKey = dd.DateKey
GROUP BY
    db.Building_ID,
    dd.Year
ORDER BY
    dd.Year,
    db.Building_ID;
SELECT *
FROM property_dw.SummaryOccupancy_BuildingYear
ORDER BY Building_ID, Year;
