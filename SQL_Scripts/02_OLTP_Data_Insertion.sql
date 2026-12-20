-- Property Management System | MSBA202 academic group project
-- SQL excerpts transcribed from the original project reports.
-- Not verified as a standalone runnable database setup.
-- Source: GROUP PROJECT Part1.docx
-- Lease IDs 1-4 are referenced by resident data but their inserts are not in the report.
-- Original sample records are preserved; review before public upload.
USE zagitest1;

-- Manager
INSERT INTO Manager (Manager_ID, Manager_Name, Manager_Contact, Manager_Salary)
VALUES
(1, 'Ava Patel', 'ava.patel@propertymgmt.com', 95000.00),
(2, 'Marcus Lee', 'marcus.lee@propertymgmt.com', 88000.00),
(3, 'Sophia Chen', 'sophia.chen@propertymgmt.com', 91000.00),
(4, 'Daniel Rivera', 'daniel.rivera@propertymgmt.com', 87000.00),
(5, 'Emma Thompson', 'emma.thompson@propertymgmt.com', 93000.00),
(6, 'Liam Johnson', 'liam.johnson@propertymgmt.com', 89000.00),
(7, 'Olivia Martinez', 'olivia.martinez@propertymgmt.com', 92000.00),
(8, 'Noah Williams', 'noah.williams@propertymgmt.com', 86000.00),
(9, 'Isabella Garcia', 'isabella.garcia@propertymgmt.com', 94000.00),
(10, 'Ethan Brown', 'ethan.brown@propertymgmt.com', 90000.00);

-- Building
INSERT INTO Building (Building_ID, Manager_ID, Address)
VALUES
(101, 1, '100 Main St, Springfield'),
(102, 1, '200 Elm Ave, Springfield'),
(103, 2, '300 Oak Dr, Centerville'),
(104, 2, '400 Pine Blvd, Centerville'),
(105, 3, '500 Maple St, Greenville'),
(106, 3, '600 Cedar Lane, Greenville'),
(107, 4, '150 River Rd, Brookfield'),
(108, 4, '250 Meadow Way, Brookfield'),
(109, 5, '1200 Sunset Dr, Fairview'),
(110, 5, '1300 Sunrise Ct, Fairview'),
(111, 6, '700 Willow St, Ridgewood'),
(112, 6, '710 Birch St, Ridgewood'),
(113, 7, '800 Aspen Rd, Hillcrest'),
(114, 7, '900 Redwood Ave, Hillcrest'),
(115, 8, '1000 Forest Blvd, Lakeview'),
(116, 8, '1100 Lakeshore Dr, Lakeview'),
(117, 9, '2200 Parkside Ln, Riverbend'),
(118, 9, '2300 Highland Ave, Riverbend'),
(119, 10, '1400 Grandview Rd, Meadowlands'),
(120, 10, '1500 Valley Crest Dr, Meadowlands');

-- Apartment
INSERT INTO Apartment (Building_ID, Apt_No, Bedroom_Count, Is_Occupied)
VALUES
(101, 1, 2, 1),
(101, 2, 1, 0),
(101, 3, 3, 1),
(102, 1, 2, 0),
(103, 1, 1, 1),
(103, 2, 2, 1),
(104, 1, 3, 0),
(104, 2, 2, 1),
(105, 1, 1, 0),
(105, 2, 3, 1),
-- Added Apartments for Buildings 106–120
(106, 1, 2, 1),
(106, 2, 1, 0),
(107, 1, 1, 1),
(107, 2, 2, 0),
(108, 1, 3, 1),
(108, 2, 2, 1),
(109, 1, 2, 1),
(109, 2, 2, 0),
(110, 1, 1, 0),
(110, 2, 3, 1),
(111, 1, 2, 1),
(111, 2, 1, 0),
(112, 1, 1, 1),
(112, 2, 2, 1),
(113, 1, 2, 1),
(113, 2, 3, 0),
(114, 1, 1, 0),
(114, 2, 2, 1),
(115, 1, 2, 1),
(115, 2, 1, 0),
(116, 1, 3, 1),
(116, 2, 2, 0),
(117, 1, 1, 1),
(117, 2, 2, 0),
(118, 1, 2, 1),
(118, 2, 3, 0),
(119, 1, 1, 0),
(119, 2, 2, 1),
(120, 1, 2, 1),
(120, 2, 3, 1);

-- Corporate client
INSERT INTO Corporate_Client (Client_ID, Client_Name, Company_Name, Company_Phone)
VALUES
(10, 'Emma Johnson', 'Acme Logistics', '555-1111'),
(11, 'Noah Kim', 'Bright Tech', '555-2222'),
(12, 'Liam Brown', 'City Finance', '555-3333'),
(13, 'Olivia Davis', 'Metro Health', '555-4444'),
(14, 'Ethan Wilson', 'Zenith Builders', '555-5555'),
-- Additional Corporate Clients
(15, 'Sophia Miller', 'Evergreen Solutions', '555-6666'),
(16, 'James Anderson', 'Pioneer Media', '555-7777'),
(17, 'Mia Thompson', 'NorthStar Insurance', '555-8888'),
(18, 'Lucas Martinez', 'Skyline Consulting', '555-9999'),
(19, 'Ava Robinson', 'Prime Innovations', '555-1212'),
(20, 'William Harris', 'Summit Retail Group', '555-1313'),
(21, 'Isabella Clark', 'BluePeak Engineering', '555-1414'),
(22, 'Benjamin Lewis', 'Global Freight Corp', '555-1515'),
(23, 'Amelia Walker', 'Unified Systems Ltd', '555-1616'),
(24, 'Michael Scott', 'Dunder Mifflin Paper Co.', '555-1717');

-- Lease
-- (optional) INSERT sample leases
INSERT INTO Lease (Lease_ID, Building_ID, Apt_No, Start_Date, End_Date, Monthly_Rent)
VALUES
(5, 106, 1, '2025-05-01', '2026-04-30', 1750.00),
(6, 106, 2, '2025-06-01', '2026-05-31', 1500.00),
(7, 107, 1, '2025-03-15', '2026-03-14', 1400.00),
(8, 107, 2, '2025-04-01', '2026-03-31', 1650.00),
(9, 108, 1, '2025-02-20', '2026-02-19', 2200.00),
(10, 108, 2, '2025-04-10', '2026-04-09', 2000.00),
(11, 109, 1, '2025-01-12', '2026-01-11', 1850.00),
(12, 109, 2, '2025-05-05', '2026-05-04', 1750.00),
(13, 110, 1, '2025-03-01', '2026-02-28', 1300.00),
(14, 110, 2, '2025-05-01', '2026-04-30', 2100.00),
(15, 111, 1, '2025-02-01', '2026-01-31', 1700.00),
(16, 111, 2, '2025-04-15', '2026-04-14', 1500.00),
(17, 112, 1, '2025-01-20', '2026-01-19', 1450.00),
(18, 112, 2, '2025-03-10', '2026-03-09', 1750.00),
(19, 113, 1, '2025-02-05', '2026-02-04', 1900.00),
(20, 113, 2, '2025-05-12', '2026-05-11', 2150.00),
(21, 114, 1, '2025-03-22', '2026-03-21', 1350.00),
(22, 114, 2, '2025-05-02', '2026-05-01', 1650.00),
(23, 115, 1, '2025-01-10', '2026-01-09', 1800.00),
(24, 115, 2, '2025-04-01', '2026-03-31', 1500.00),
(25, 116, 1, '2025-02-01', '2026-01-31', 2200.00),
(26, 116, 2, '2025-05-01', '2026-04-30', 1750.00),
(27, 117, 1, '2025-03-01', '2026-02-28', 1300.00),
(28, 117, 2, '2025-05-01', '2026-04-30', 1600.00),
(29, 118, 1, '2025-01-15', '2026-01-14', 1800.00),
(30, 118, 2, '2025-03-20', '2026-03-19', 2200.00),
(31, 119, 1, '2025-05-01', '2026-04-30', 1400.00),
(32, 119, 2, '2025-05-10', '2026-05-09', 1900.00),
(33, 120, 1, '2025-02-18', '2026-02-17', 1750.00),
(34, 120, 2, '2025-03-22', '2026-03-21', 2300.00);

-- Resident
INSERT INTO Resident (Resident_ID, Resident_Name, Move_In_Date, Resident_Phone, Lease_ID) VALUES
(1, 'Alice Green',   '2025-01-02', '555-6011', 1),
(2, 'Bob Green',     '2025-01-02', '555-6012', 1),
(3, 'Carol Park',    '2025-03-05', '555-6021', 2),
(4, 'David Lee',     '2025-04-20', '555-6031', 3),
(5, 'Erin Lee',      '2025-04-20', '555-6032', 3),
(6, 'Frank Gomez',   '2024-01-03', '555-6041', 4),
(7, 'Hannah Miles',  '2025-02-01', '555-6051', 2),
(8, 'Ivy Patel',     '2025-01-15', '555-6061', 1),
-- Additional Residents
(9, 'Jason Smith',    '2025-04-10', '555-6071', 5),
(10,'Linda Young',    '2025-03-25', '555-6081', 6),
(11,'Mason Wright',   '2025-02-14', '555-6091', 6),
(12,'Natalie Cruz',   '2025-04-30', '555-6101', 7),
(13,'Oscar Hall',     '2025-05-01', '555-6111', 7),
(14,'Paula Kim',      '2025-02-12', '555-6121', 8),
(15,'Raj Patel',      '2025-02-15', '555-6122', 8);

-- Visitor
INSERT INTO Visitor (Visitor_ID, Visitor_Name, Visit_Date, Purpose, Resident_ID) VALUES
(101, 'Tom Rivers',     '2025-05-10', 'Family',     1),
(102, 'Nia Jones',      '2025-05-12', 'Friend',     3),
(103, 'Oliver Gray',    '2025-05-13', 'Delivery',   4),
(104, 'Peter Alvarez',  '2025-05-14', 'Business',   3),
(105, 'Quinn Carter',   '2025-05-15', 'Friend',     2),
(106, 'Rita Flores',    '2025-05-16', 'Family',     5),
-- Additional Visitors
(107, 'Samuel Lee',     '2025-05-17', 'Family',     6),
(108, 'Tina Morris',    '2025-05-17', 'Delivery',   7),
(109, 'Uma Singh',      '2025-05-18', 'Friend',     8),
(110, 'Victor Ramos',   '2025-05-19', 'Business',   9),
(111, 'Wendy Carter',   '2025-05-20', 'Friend',     10),
(112, 'Xander Holt',    '2025-05-21', 'Delivery',   11),
(113, 'Yara Gomez',     '2025-05-22', 'Family',     12),
(114, 'Zane Brooks',    '2025-05-23', 'Friend',     13);

-- Sample data checks
SELECT * FROM Manager;

SELECT * FROM Building;

SELECT * FROM Apartment;

 SELECT * FROM Corporate_Client;
