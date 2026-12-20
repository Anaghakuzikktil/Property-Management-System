-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT Part1.docx
-- Query 11 uses Lease_Start_Date / Lease_End_Date as in the report;
-- the documented Lease DDL uses Start_Date / End_Date instead.
USE zagitest1;

-- Query 1: Which apartments are currently vacant, and who manages the building they’re in?
SELECT
    b.Building_ID,
    a.Apt_No,
    a.Bedroom_Count,
    b.Address,
    m.Manager_Name
FROM Apartment a
JOIN Building b
    ON a.Building_ID = b.Building_ID
JOIN Manager m
    ON b.Manager_ID = m.Manager_ID
WHERE a.Is_Occupied = 0
ORDER BY b.Building_ID, a.Apt_No;

-- Query 2: What is the occupancy rate (percentage) for each building?
SELECT
    b.Building_ID,
    b.Address,
    COUNT(*) AS Total_Apartments,
    SUM(CASE WHEN a.Is_Occupied = 1 THEN 1 ELSE 0 END) AS Occupied_Apartments,
    SUM(CASE WHEN a.Is_Occupied = 0 THEN 1 ELSE 0 END) AS Vacant_Apartments,
    ROUND(
        100.0 * SUM(CASE WHEN a.Is_Occupied = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Occupancy_Percentage
FROM Building b
JOIN Apartment a
    ON b.Building_ID = a.Building_ID
GROUP BY b.Building_ID, b.Address
ORDER BY b.Building_ID;

-- Query 3: Which managers have at least 2 vacant apartments across all their buildings?
SELECT
    m.Manager_ID,
    m.Manager_Name,
    COUNT(*) AS Vacant_Apartments
FROM Manager m
JOIN Building b
    ON m.Manager_ID = b.Manager_ID
JOIN Apartment a
    ON b.Building_ID = a.Building_ID
WHERE a.Is_Occupied = 0
GROUP BY m.Manager_ID, m.Manager_Name
HAVING COUNT(*) >= 2
ORDER BY Vacant_Apartments DESC, m.Manager_ID;

-- Query 4: Which buildings are managed by managers whose salary is above the average manager salary?
SELECT
    b.Building_ID,
    b.Address,
    m.Manager_Name,
    m.Manager_Salary
FROM Building b
JOIN Manager m
    ON b.Manager_ID = m.Manager_ID
WHERE m.Manager_Salary > (
    SELECT AVG(Manager_Salary)
    FROM Manager
)
ORDER BY m.Manager_Salary DESC, b.Building_ID;

-- Query 5: Which buildings currently have at least one vacant 3-bedroom apartment?
SELECT DISTINCT
    b.Building_ID,
    b.Address
FROM Building b
WHERE EXISTS (
    SELECT 1
    FROM Apartment a
    WHERE a.Building_ID = b.Building_ID
      AND a.Bedroom_Count = 3
      AND a.Is_Occupied = 0
)
ORDER BY b.Building_ID;

-- Query 6: How many buildings does each manager oversee? (Include managers even if they had none.)
SELECT
    m.Manager_ID,
    m.Manager_Name,
    COUNT(b.Building_ID) AS Building_Count
FROM Manager m
LEFT JOIN Building b
    ON m.Manager_ID = b.Manager_ID
GROUP BY m.Manager_ID, m.Manager_Name
ORDER BY m.Manager_ID;

-- Query 7: Which managers have at least one building that is fully occupied (no vacancies)?
SELECT DISTINCT
    m.Manager_ID,
    m.Manager_Name
FROM Manager m
JOIN Building b
    ON m.Manager_ID = b.Manager_ID
JOIN (
    SELECT
        Building_ID,
        SUM(CASE WHEN Is_Occupied = 1 THEN 1 ELSE 0 END) AS Occupied,
        COUNT(*) AS Total
    FROM Apartment
    GROUP BY Building_ID
) x
    ON b.Building_ID = x.Building_ID
WHERE x.Occupied = x.Total
ORDER BY m.Manager_ID;

-- Query 8: How many corporate clients do we have by the first letter of their company name?
SELECT
    LEFT(Company_Name, 1) AS Company_Initial,
    COUNT(*) AS Client_Count
FROM Corporate_Client
GROUP BY LEFT(Company_Name, 1)
ORDER BY Company_Initial;

-- Query 9: For each manager, what is the average number of bedrooms among their occupied apartments?
SELECT
    m.Manager_ID,
    m.Manager_Name,
    ROUND(AVG(a.Bedroom_Count), 2) AS Avg_Bedrooms_Occupied
FROM Manager m
JOIN Building b
    ON m.Manager_ID = b.Manager_ID
JOIN Apartment a
    ON b.Building_ID = a.Building_ID
WHERE a.Is_Occupied = 1
GROUP BY m.Manager_ID, m.Manager_Name
ORDER BY m.Manager_ID;

-- Query 10: Which are the top 3 buildings by number of occupied apartments?
SELECT
    b.Building_ID,
    b.Address,
    COUNT(*) AS Total_Apartments,
    SUM(CASE WHEN a.Is_Occupied = 1 THEN 1 ELSE 0 END) AS Occupied_Apartments
FROM Building b
JOIN Apartment a
    ON b.Building_ID = a.Building_ID
GROUP BY b.Building_ID, b.Address
ORDER BY Occupied_Apartments DESC, b.Building_ID
LIMIT 3;

-- Query 11: Who are the current residents and where do they live (building & apartment)?
	SELECT r.Resident_Name, l.Building_ID, l.Apt_No
	FROM Resident r
	JOIN Lease l ON l.Lease_ID = r.Lease_ID
	WHERE CURDATE() BETWEEN l.Lease_Start_Date AND l.Lease_End_Date
	ORDER BY l.Building_ID, l.Apt_No, r.Resident_Name;

-- Query 12: Count how many visitors each resident has had?
SELECT r.Resident_Name, COUNT(v.Visitor_ID) AS Total_Visitors
FROM Resident r
LEFT JOIN Visitor v ON v.Resident_ID = r.Resident_ID
GROUP BY r.Resident_Name
ORDER BY Total_Visitors DESC;

-- Query 13: Find residents who have never had any visitors
SELECT r.Resident_Name
FROM Resident r
LEFT JOIN Visitor v ON v.Resident_ID = r.Resident_ID
WHERE v.Visitor_ID IS NULL
ORDER BY r.Resident_Name;

-- Query 14: Count total residents per building
SELECT l.Building_ID, COUNT(r.Resident_ID) AS Total_Residents
FROM Resident r
JOIN Lease l ON r.Lease_ID = l.Lease_ID
GROUP BY l.Building_ID
ORDER BY l.Building_ID;

-- Query 15: Show visitors and the residents they came to see
  	SELECT v.Visitor_Name, v.Purpose, r.Resident_Name, v.Visit_Date
           	FROM Visitor v
	JOIN Resident r
  	ON v.Resident_ID = r.Resident_ID
	ORDER BY r.Resident_Name, v.Visit_Date;
