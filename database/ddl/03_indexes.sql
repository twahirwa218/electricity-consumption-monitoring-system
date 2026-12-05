-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 03_indexes.sql
-- Purpose: Create indexes to improve database query performance.
-- Index for CONSUMPTION_READING foreign key Zone_ID
CREATE INDEX idx_consumption_zone
ON CONSUMPTION_READING (ZONE_ID)
TABLESPACE ELEC_IDX;

-- Index for PEAK_DEMAND_ALERT foreign key Reading_ID
CREATE INDEX idx_alert_reading
ON PEAK_DEMAND_ALERT (READING_ID)
TABLESPACE ELEC_IDX;

-- INDEX JUSTIFICATION
-- IDX_CONSUMPTION_ZONE:
-- Speeds up searches and filtering of consumption readings by Zone_ID.
-- IDX_ALERT_READING:
-- Improves lookup of peak-demand alerts linked to consumption readings.
--
-- PERFORMANCE TEST:
-- The indexed query used INDEX RANGE SCAN with an estimated cost of 166.
-- The full table scan had an estimated cost of 173.
-- This demonstrates a lower estimated query cost when using the index.

-- Move primary key and unique constraint indexes to ELEC_IDX

ALTER INDEX PK_CONSUMPTION_READING REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX UQ_CONSUMPTION_TIME_ZONE REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX PK_DISTRIBUTION_ZONE REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX UQ_DISTRIBUTION_ZONE_NAME REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX PK_PEAK_DEMAND_ALERT REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX PK_TIME_DIMENSION REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX UQ_TIME_DATETIME REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX PK_WEATHER_READING REBUILD TABLESPACE ELEC_IDX;
ALTER INDEX UQ_WEATHER_TIME REBUILD TABLESPACE ELEC_IDX;
