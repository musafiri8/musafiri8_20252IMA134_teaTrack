# Phase III  Database (PDB) Creation & Verification

## Environment
- **Oracle version:** Oracle AI Database 26ai Free (Windows)
- **CDB:** FREE (CDB)
- **PDB used:** AR_PDB_20252IMA134 (CON_ID 4, READ WRITE)
- **Application User:** 	eatrack_user (Local user inside AR_PDB_20252IMA134, COMMON = NO)
- **Default tablespace:** USERS
- **Grants:** CONNECT, RESOURCE, CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER, CREATE SEQUENCE

## Verification Evidence
The combined screenshot pdb_and_user_verification.png captures the full verification sequence in SQL*Plus:
1. **Root Container Check:** SELECT SYS_CONTEXT('USERENV','CON_NAME') FROM dual;  CDB
2. **PDB Status:** SELECT con_id, name, open_mode FROM v;
   - FREEPDB1 (CON_ID 3)  READ WRITE
   - AR_PDB_20252IMA134 (CON_ID 4)  READ WRITE
3. **Container Switch:** ALTER SESSION SET CONTAINER = AR_PDB_20252IMA134;  Session altered.
4. **PDB Connection Check:** SELECT SYS_CONTEXT('USERENV','CON_NAME') FROM dual;  AR_PDB_20252IMA134
5. **User Verification:** SELECT username, common, con_id FROM cdb_users WHERE username='TEATRACK_USER';  TEATRACK_USER, NO, 4

## Scripts Included
- database/pdb_setup.sql  Reference script for PDB creation
- database/user_setup.sql  Creates 	eatrack_user inside AR_PDB_20252IMA134 and grants privileges

## Screenshot
- pdb_and_user_verification.png  Combined SQL*Plus screenshot proving PDB open mode, container switch, and user creation
