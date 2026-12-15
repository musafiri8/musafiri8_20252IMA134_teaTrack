# Phase III — Database (PDB) Creation

## Environment
- **Oracle version:** Oracle AI Database 26ai Free (Windows)
- **CDB:** FREE
- **PDB used:** AR_PDB_20252IMA134 (READ WRITE, CON_ID 4)
- **Application User:** teatrack_user (local user in PDB)
- **Password:** TeaTrack_User_2026
- **Default tablespace:** USERS
- **Grants:** CONNECT, RESOURCE, CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER, CREATE SEQUENCE

## Verification Steps
1. Connected as SYSDBA → SHOW PDBS; → AR_PDB_20252IMA134 READ WRITE (CON_ID 4)
2. Switched container: ALTER SESSION SET CONTAINER = AR_PDB_20252IMA134;
3. Created teatrack_user + grants → Grant succeeded
4. Verified: SELECT username, common, con_id FROM cdb_users WHERE username='TEATRACK_USER'; → NO, CON_ID 4
5. Connected as teatrack_user to localhost:1521/AR_PDB_20252IMA134 → success

## Screenshots
- screenshot_pdbs.png — SHOW PDBS output
- screenshot_connection.png — SYS_CONTEXT con_name = AR_PDB_20252IMA134
- screenshot_user.png — CDB_USERS showing TEATRACK_USER (NO, CON_ID 4)
- screenshot_grant.png — GRANT succeeded
- screenshot_connection_user.png — login as teatrack_user
