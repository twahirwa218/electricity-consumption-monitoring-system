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
