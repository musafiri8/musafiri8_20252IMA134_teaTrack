SET SERVEROUTPUT ON

-- Show objects compiled
SELECT object_name, object_type, status FROM user_objects
WHERE object_name IN ('FN_QUALITY_ADJUST','FN_FARMER_BALANCE','RECORD_DELIVERY',
'COMPUTE_FARMER_PAYMENT','CREATE_PAYMENT_BATCH','PKG_TEA_OPS')
ORDER BY object_type, object_name;

-- Test function
BEGIN
  DBMS_OUTPUT.PUT_LINE('Quality adjust 40kg grade A: ' || fn_quality_adjust(40, 'A'));
  DBMS_OUTPUT.PUT_LINE('Quality adjust 25kg grade B: ' || fn_quality_adjust(25, 'B'));
END;
/

-- Show existing payment batch
SELECT batch_id, COUNT(*) AS payment_count, SUM(net_amount) AS total_net
FROM PAYMENT WHERE batch_id = 'B001' GROUP BY batch_id;

-- Show sample payments
SELECT payment_id, farmer_id, gross_amount, deductions, net_amount
FROM PAYMENT WHERE ROWNUM <= 10;