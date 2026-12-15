-- Phase III: Create Pluggable Database for teaTrack
-- Run as SYSDBA in the root container (CDB)

CREATE PLUGGABLE DATABASE teatrack_pdb
  ADMIN USER teatrack_admin IDENTIFIED BY "TeaTrack_2026"
  ROLES = (DBA)
  DEFAULT TABLESPACE teatrack_data
    DATAFILE 'C:\oracle\oradata\teatrack_pdb\teatrack_data01.dbf'
    SIZE 250M AUTOEXTEND ON
  FILE_NAME_CONVERT = ('C:\oracle\oradata\ORCL\pdbseed\', 'C:\oracle\oradata\teatrack_pdb\')
  STORAGE (MAXSIZE 2G);

-- Open the PDB
ALTER PLUGGABLE DATABASE teatrack_pdb OPEN;
ALTER PLUGGABLE DATABASE teatrack_pdb SAVE STATE;

-- Verify
SHOW PDBS;
