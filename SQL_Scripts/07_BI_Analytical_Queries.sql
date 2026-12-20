-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT PART2 (1).docx
-- Original report queries preserved. Review FactLease grain before interpreting revenue.
-- Year grouping uses lease start date, not actual cash receipt dates.

-- Report 1: Rental revenue by building and year
USE property_dw;
SELECT
    db.Building_ID,
    db.Address,
    dd.Year,
    COUNT(DISTINCT fl.Lease_ID) AS Lease_Count,
    SUM(fl.Monthly_Rent * fl.Lease_Duration_Months) AS Total_Lease_Revenue
FROM FactLease fl
JOIN DimBuilding db  ON fl.Building_Key = db.Building_Key
JOIN DimDate     dd  ON fl.DateKey = dd.DateKey
GROUP BY
    db.Building_ID,
    db.Address,
    dd.Year
ORDER BY
    dd.Year,
    db.Building_ID;

-- Report 2: Occupancy trends
-- Report 2: Occupancy trend (leased units vs total units) by building and year
-- Assumption: each row in FactLease = one lease for one apartment (ApartmentKey)
WITH TotalApts AS (
    SELECT
        Building_ID,
        COUNT(*) AS Total_Apartments
    FROM DimApartment
    GROUP BY Building_ID
)
SELECT
    db.Building_ID,
    db.Address,
    dd.Year,
    ta.Total_Apartments,
    COUNT(DISTINCT fl.ApartmentKey) AS Apartments_With_Leases,
    ROUND(
        100.0 * COUNT(DISTINCT fl.ApartmentKey) / ta.Total_Apartments,
        2
    ) AS Occupancy_Percentage
FROM FactLease fl
JOIN DimBuilding db  ON fl.Building_Key = db.Building_Key
JOIN DimDate     dd  ON fl.DateKey = dd.DateKey
JOIN TotalApts   ta  ON ta.Building_ID = db.Building_ID
GROUP BY
    db.Building_ID,
    db.Address,
    dd.Year,
    ta.Total_Apartments
ORDER BY
    dd.Year,
    Occupancy_Percentage DESC;

-- Report 3: Inspection issues
SELECT
    db.Building_ID,
    db.Address,
    dd.Year,
    COUNT(fi.Inspection_ID) AS Inspection_Count,
    SUM(fi.Issues_Found)    AS Total_Issues_Found,
    ROUND(
        AVG(fi.Issues_Found),
        2
    ) AS Avg_Issues_Per_Inspection
FROM FactInspection fi
JOIN DimBuilding  db ON fi.Building_Key = db.Building_Key
JOIN DimDate      dd ON fi.DateKey     = dd.DateKey
GROUP BY
    db.Building_ID,
    db.Address,
    dd.Year
ORDER BY
    dd.Year,
    Total_Issues_Found DESC;

-- Report 4: Inspector performance
SELECT
    di.Inspector_ID,
    di.Inspector_Name,
    COUNT(fi.Inspection_ID) AS Inspections_Completed,
    SUM(fi.Issues_Found)    AS Total_Issues_Reported,
    ROUND(AVG(fi.Issues_Found), 2) AS Avg_Issues_Per_Inspection,
    ROUND(AVG(fi.DaysUntilNext), 1) AS Avg_Days_Until_Next_Inspection
FROM FactInspection fi
JOIN DimInspector  di ON fi.InspectorKey = di.InspectorKey
GROUP BY
    di.Inspector_ID,
    di.Inspector_Name
ORDER BY
    Inspections_Completed DESC;

-- Report 5: Lifetime rent by client
SELECT
    dc.Client_ID,
    dc.Client_Name,
    SUM(fl.Monthly_Rent * fl.Lease_Duration_Months) AS Total_Lifetime_Rent,
    COUNT(DISTINCT fl.Lease_ID) AS Lease_Count
FROM FactLease fl
JOIN DimClient dc ON fl.ClientKey = dc.ClientKey
JOIN DimDate  dd ON fl.DateKey   = dd.DateKey
GROUP BY
    dc.Client_ID,
    dc.Client_Name
ORDER BY
    Total_Lifetime_Rent DESC;
