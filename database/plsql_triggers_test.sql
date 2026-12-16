SET SERVEROUTPUT ON

SELECT trigger_name, status FROM user_triggers
WHERE trigger_name LIKE 'TRG_%' ORDER BY trigger_name;

BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9001', 'F001', 'S01', SYSDATE - 1, 30, 'A');
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Valid delivery D9001 inserted.');
END;
/

BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9002', 'F001', 'S01', SYSDATE - 1, 0, 'A');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9003', 'F001', 'S01', SYSDATE - 1, 20, 'Z');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

BEGIN
  INSERT INTO PAYMENT (payment_id, batch_id, farmer_id, gross_amount, deductions, net_amount)
  VALUES ('P9001', 'B001', 'F001', 1000, 50, 950);
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

SELECT audit_id, table_name, action, user_name, TO_CHAR(action_time,'YYYY-MM-DD HH24:MI:SS') AS action_time
FROM AUDIT_LOG ORDER BY audit_id DESC FETCH FIRST 10 ROWS ONLY;