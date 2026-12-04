-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 03_tablespaces.sql

-- Run inside I_20252SEN351_INEZA_ELEC_DB as SYSDBA.

-- Create permanent data tablespace
CREATE TABLESPACE elec_data
DATAFILE 'C:\APP\USER\PRODUCT\21C\ORADATA\XE\INEZA_ELEC\elec_data01.dbf'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create permanent index tablespace
CREATE TABLESPACE elec_idx
DATAFILE 'C:\APP\USER\PRODUCT\21C\ORADATA\XE\INEZA_ELEC\elec_idx01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace
CREATE TEMPORARY TABLESPACE elec_temp
TEMPFILE 'C:\APP\USER\PRODUCT\21C\ORADATA\XE\INEZA_ELEC\elec_temp01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set default and temporary tablespaces
ALTER USER ineza_admin
DEFAULT TABLESPACE elec_data
TEMPORARY TABLESPACE elec_temp;

-- Grant unlimited quota
ALTER USER ineza_admin QUOTA UNLIMITED ON elec_data;
ALTER USER ineza_admin QUOTA UNLIMITED ON elec_idx;
