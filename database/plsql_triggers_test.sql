SET SERVEROUTPUT ON

-- 1) List triggers
SELECT trigger_name, status FROM user_triggers
WHERE trigger_name LIKE 'TRG_%' ORDER BY trigger_name;

-- 2) Test valid delivery (should succeed and be audited)
BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9001', 'F001', 'S01', SYSDATE - 1, 30, 'A');
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Valid delivery D9001 inserted.');
END;
/

-- 3) Test invalid weight (should be blocked by trigger)
BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9002', 'F001', 'S01', SYSDATE - 1, 0, 'A');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- 4) Test invalid grade (should be blocked)
BEGIN
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES ('D9003', 'F001', 'S01', SYSDATE - 1, 20, 'Z');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- 5) Test double payment block
BEGIN
  INSERT INTO PAYMENT (payment_id, batch_id, farmer_id, gross_amount, deductions, net_amount)
  VALUES ('P9001', 'B001', 'F001', 1000, 50, 950);
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- 6) Show audit log entries generated
SELECT audit_id, table_name, action, user_name, TO_CHAR(action_time,'YYYY-MM-DD HH24:MI:SS') AS action_time
FROM AUDIT_LOG ORDER BY audit_id DESC FETCH FIRST 10 ROWS ONLY;