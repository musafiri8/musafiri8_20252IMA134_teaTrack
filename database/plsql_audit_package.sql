CREATE OR REPLACE PACKAGE pkg_audit AS
  PROCEDURE log_action (
    p_table_name IN VARCHAR2,
    p_action     IN VARCHAR2,
    p_old_value  IN VARCHAR2 DEFAULT NULL,
    p_new_value  IN VARCHAR2 DEFAULT NULL
  );
END pkg_audit;
/

CREATE OR REPLACE PACKAGE BODY pkg_audit AS
  PROCEDURE log_action (
    p_table_name IN VARCHAR2,
    p_action     IN VARCHAR2,
    p_old_value  IN VARCHAR2 DEFAULT NULL,
    p_new_value  IN VARCHAR2 DEFAULT NULL
  ) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
  BEGIN
    INSERT INTO AUDIT_LOG (table_name, action, user_name, action_time, old_value, new_value)
    VALUES (p_table_name, p_action, USER, SYSTIMESTAMP, p_old_value, p_new_value);
    COMMIT;
  END log_action;
END pkg_audit;
/