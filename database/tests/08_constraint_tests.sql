-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System
-- Script: 08_constraint_tests.sql
-- Purpose: Demonstrate PRIMARY KEY, FOREIGN KEY, UNIQUE,
-- NOT NULL and CHECK constraint enforcement.

-- TEST 1: PRIMARY KEY
INSERT INTO TIME_DIMENSION (Time_ID, DateTime)
VALUES (1, TIMESTAMP '2099-01-01 00:00:00');

-- Expected: ORA-00001

-- TEST 2: FOREIGN KEY
INSERT INTO WEATHER_READING (
    Weather_ID, Time_ID, Temperature
)
VALUES (9999999, 9999999, 25);

-- Expected: ORA-02291

-- TEST 3: UNIQUE
INSERT INTO DISTRIBUTION_ZONE (Zone_ID, Zone_Name)
VALUES (4, 'Zone 1');

-- Expected: ORA-00001

-- TEST 4: NOT NULL
INSERT INTO TIME_DIMENSION (Time_ID, DateTime)
VALUES (9999998, NULL);

-- Expected: ORA-01400

-- TEST 5: CHECK
INSERT INTO PEAK_DEMAND_ALERT (
    Alert_ID, Reading_ID, Alert_Date, Alert_Status
)
VALUES (
    9999999, 1, TIMESTAMP '2017-01-01 00:00:00', 'PENDING'
);

-- Expected: ORA-02290
