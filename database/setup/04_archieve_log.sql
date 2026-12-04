-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 04_archive_log.sql

-- Run as SYSDBA in CDB$ROOT using SQL*Plus.
-- ARCHIVELOG is configured at the Container Database (CDB) level.
-- It cannot be enabled separately for an individual Pluggable Database (PDB).
-- Therefore, enabling it affects all PDBs within the CDB.

-- Configure the Fast Recovery Area.
ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE = 2G SCOPE=BOTH;

ALTER SYSTEM SET DB_RECOVERY_FILE_DEST =
'C:\APP\USER\PRODUCT\21C\ORADATA\XE\FRA'
SCOPE=BOTH;

-- Restart the CDB in MOUNT mode to enable ARCHIVELOG.
SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;

-- Verify archive log mode.
ARCHIVE LOG LIST;
