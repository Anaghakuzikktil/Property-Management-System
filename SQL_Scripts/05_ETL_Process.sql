-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT PART2 (1).docx
-- Requires the original zagitest1 operational database, including inspection tables.
-- FactLease uses one row per resident per lease; the deposit is an assumption.

-- Load DimDate
USE property_dw;
INSERT INTO DimDate (DateKey, FullDate, Day, Month, MonthName, Quarter, Year)
SELECT DISTINCT
    DATE_FORMAT(d, '%Y%m%d') + 0        AS DateKey,
    d                                   AS FullDate,
    DAY(d)                              AS Day,
    MONTH(d)                            AS Month,
    DATE_FORMAT(d, '%M')                AS MonthName,
    QUARTER(d)                          AS Quarter,
    YEAR(d)                             AS Year
FROM (
    -- Lease start dates
    SELECT Start_Date AS d FROM zagitest1.Lease
    UNION
    -- Lease end dates
    SELECT End_Date        FROM zagitest1.Lease
    UNION
    -- Inspection dates
    SELECT Inspection_Date FROM zagitest1.Inspection
    UNION
    -- Next inspection dates
    SELECT Next_Inspection_Date FROM zagitest1.Inspection
) AS dates
WHERE d IS NOT NULL;
-- Load DimBuilding
USE property_dw;
INSERT INTO DimBuilding (Building_ID, Manager_ID, Address)
SELECT Building_ID, Manager_ID, Address
FROM zagitest1.Building;
-- Load DimApartment
INSERT INTO DimApartment (Building_ID, Apt_No, Bedroom_Count)
SELECT Building_ID, Apt_No, Bedroom_Count
FROM zagitest1.Apartment;
-- Load DimClient (treat each Resident as a client)
INSERT INTO DimClient (Client_ID, Client_Name)
SELECT Resident_ID, Resident_Name
FROM zagitest1.Resident;
-- Load DimInspector
INSERT INTO DimInspector (Inspector_ID, Inspector_Name)
SELECT Inspector_ID, Inspector_Name
FROM zagitest1.Inspector;
SELECT COUNT(*) FROM DimBuilding;
SELECT COUNT(*) FROM DimApartment;
SELECT COUNT(*) FROM DimClient;
SELECT COUNT(*) FROM DimInspector;
SELECT COUNT(*) FROM DimDate;
-- ETL STEP 3 – Load FactLease
INSERT INTO FactLease (
    Lease_ID,
    Monthly_Rent,
    Security_Deposit,
    Lease_Duration_Months,
    NewLeaseFlag,
    EndLeaseFlag,
    DateKey,
    Building_Key,
    ClientKey,
    ApartmentKey
)
SELECT
    l.Lease_ID,
    l.Monthly_Rent,
    l.Monthly_Rent * 1.5 AS Security_Deposit,  -- simple assumption
    TIMESTAMPDIFF(MONTH, l.Start_Date, l.End_Date) AS Lease_Duration_Months,
    1 AS NewLeaseFlag,
    CASE WHEN l.End_Date < '2026-01-01' THEN 1 ELSE 0 END AS EndLeaseFlag,
    d.DateKey,
    db.Building_Key,
    dc.ClientKey,
    da.ApartmentKey
FROM zagitest1.Lease l
JOIN zagitest1.Resident r
      ON r.Lease_ID = l.Lease_ID          -- one fact row per resident on the lease
JOIN property_dw.DimDate d
      ON d.FullDate = l.Start_Date
JOIN property_dw.DimBuilding db
      ON db.Building_ID = l.Building_ID
JOIN property_dw.DimApartment da
      ON da.Building_ID = l.Building_ID
     AND da.Apt_No      = l.Apt_No
JOIN property_dw.DimClient dc
      ON dc.Client_ID = r.Resident_ID;
SELECT * FROM FactLease LIMIT 10;

-- ETL STEP 4 – Load FactInspection
INSERT INTO FactInspection (
    Inspection_ID,
    InspectionCount,
    DaysUntilNext,
    Issues_Found,
    DateKey,
    Building_Key,
    InspectorKey
)
SELECT
    i.Inspection_ID,
    1 AS InspectionCount,
    DATEDIFF(i.Next_Inspection_Date, i.Inspection_Date) AS DaysUntilNext,
    i.Issues_Found,
    d.DateKey,
    db.Building_Key,
    di.InspectorKey
FROM zagitest1.Inspection i
JOIN property_dw.DimDate d
      ON d.FullDate = i.Inspection_Date
JOIN property_dw.DimBuilding db
      ON db.Building_ID = i.Building_ID
JOIN property_dw.DimInspector di
      ON di.Inspector_ID = i.Inspector_ID;
SELECT * FROM FactInspection LIMIT 10;
