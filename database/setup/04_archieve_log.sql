-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 04_archive_log.sql

-- Check the current archive log mode.
-- Archive logging is configured at the Container Database (CDB) level.
-- It cannot be enabled separately for an individual Pluggable Database (PDB).
-- The current database mode is NOARCHIVELOG.
-- This setting applies to all PDBs within this CDB.

SELECT LOG_MODE FROM V$DATABASE;
