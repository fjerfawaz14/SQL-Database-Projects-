
CREATE DATABASE HajjAndUmrah;
USE HajjAndUmrah;

CREATE TABLE Accommodation (
    Accommodation_ID INT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Number_of_Rooms INT NOT NULL,
    CONSTRAINT chk_rooms CHECK (Number_of_Rooms > 0)
);

CREATE TABLE Travel_Group (
    Group_ID INT PRIMARY KEY,
    Group_leader_Name VARCHAR(60) NOT NULL,
    Number_of_Members INT NOT NULL,
    Arrival_Time DATETIME NOT NULL,
    Departure_Time DATETIME NOT NULL,
    Accommodation_ID INT NOT NULL,
    CONSTRAINT chk_members CHECK (Number_of_Members > 0),
    CONSTRAINT chk_dates CHECK (Departure_Time > Arrival_Time),
    FOREIGN KEY (Accommodation_ID) REFERENCES Accommodation(Accommodation_ID)
);

CREATE TABLE Transportation (
    Transportation_ID INT PRIMARY KEY,
    Driver_Name VARCHAR(100) NOT NULL,
    Capacity INT NOT NULL,
    CONSTRAINT chk_capacity CHECK (Capacity > 0)
);

CREATE TABLE Member (
    Member_ID INT PRIMARY KEY,
    Member_Name VARCHAR(100) NOT NULL,
    Visa_Number VARCHAR(20) NOT NULL UNIQUE,
    Group_ID INT NOT NULL,
    CONSTRAINT FK_Member_TravelGroup
        FOREIGN KEY (Group_ID) REFERENCES Travel_Group(Group_ID)
);

CREATE TABLE Member_Transportation (
    Member_ID INT,
    Transportation_ID INT,
    PRIMARY KEY (Member_ID, Transportation_ID),
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    FOREIGN KEY (Transportation_ID) REFERENCES Transportation(Transportation_ID)
);


INSERT INTO Accommodation VALUES
(1, 'Mina-Camp A', 150),
(2, 'Arafat - Sector 3', 200),
(3, 'Makkah Tower- Floor 5', 50),
(4, 'Aziziyah Building B', 80),
(5, 'Mina - Camp C', 120);

INSERT INTO Travel_Group VALUES
(1, 'Srah Mohammed', 51, '2026-06-15 20:00:00', '2026-06-18 08:00:00', 1),
(2, 'Afaf Ali',      35, '2026-06-22 10:00:00', '2026-06-27 12:00:00', 2),
(3, 'Ahmed Saeele',  25, '2026-06-18 04:00:00', '2026-06-23 21:00:00', 3),
(4, 'Fajr Fwaz',     45, '2026-06-22 10:00:00', '2026-06-27 12:00:00', 4),
(5, 'Omar Hasan',    25, '2026-06-29 07:00:00', '2026-07-04 21:00:00', 5);

INSERT INTO Transportation (Transportation_ID, Driver_Name, Capacity) VALUES
(101, 'Ahmed Ali', 50),
(102, 'Mohammed Saleh', 30),
(103, 'Khalid Omar', 45),
(104, 'Saeed Nasser', 25),
(105, 'Fahad Abdullah', 60);

INSERT INTO Member (Member_ID, Member_Name, Visa_Number, Group_ID) VALUES
(1, 'Ali Mohammed', 'VISA1001', 1),
(2, 'Sara Ahmed',   'VISA1002', 2),
(3, 'Omar Khalid',  'VISA1003', 3),
(4, 'Noura Saleh',  'VISA1004', 4),
(5, 'Mona Abdullah','VISA1005', 5);

INSERT INTO Member_Transportation (Member_ID, Transportation_ID) VALUES
(1, 101),
(2, 101),
(3, 102),
(4, 103),
(5, 104);

SELECT * FROM Accommodation;
SELECT * FROM Travel_Group;
SELECT * FROM Transportation;
SELECT * FROM Member;
SELECT * FROM Member_Transportation;


SELECT
    Accommodation_ID,
    Location,
    Number_of_Rooms
FROM Accommodation
WHERE Number_of_Rooms >= 100;

SELECT
    Group_ID,
    Group_leader_Name,
    Number_of_Members
FROM Travel_Group
WHERE Number_of_Members > 30;

SELECT
    Group_ID,
    Group_leader_Name,
    Number_of_Members
FROM Travel_Group
WHERE Number_of_Members > (
    SELECT AVG(Number_of_Members)
    FROM Travel_Group
);


SELECT Driver_Name, SUM(Capacity) AS Total_Capacity
FROM Transportation
GROUP BY Driver_Name;


SELECT AVG(Capacity) AS Average_Capacity
FROM Transportation;


SELECT t.Transportation_ID, t.Driver_Name, t.Capacity, mt.Member_ID
FROM Transportation t
JOIN Member_Transportation mt ON t.Transportation_ID = mt.Transportation_ID;
