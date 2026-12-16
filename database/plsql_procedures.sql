CREATE OR REPLACE PROCEDURE record_delivery (
  p_delivery_id IN VARCHAR2, p_farmer_id IN VARCHAR2, p_shed_id IN VARCHAR2,
  p_delivery_date IN DATE, p_weight_kg IN NUMBER, p_grade IN VARCHAR2
) IS
  v_count NUMBER;
BEGIN
  IF p_weight_kg IS NULL OR p_weight_kg <= 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Weight must be > 0');
  END IF;
  IF p_delivery_date > SYSDATE THEN
    RAISE_APPLICATION_ERROR(-20003, 'Delivery date cannot be in the future');
  END IF;
  SELECT COUNT(*) INTO v_count FROM GRADE_RATE WHERE grade = p_grade;
  IF v_count = 0 THEN
    RAISE_APPLICATION_ERROR(-20002, 'Invalid grade: ' || p_grade);
  END IF;
  INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
  VALUES (p_delivery_id, p_farmer_id, p_shed_id, p_delivery_date, p_weight_kg, p_grade);
  COMMIT;
EXCEPTION
  WHEN DUP_VAL_ON_INDEX THEN
    RAISE_APPLICATION_ERROR(-20004, 'Delivery ID already exists: ' || p_delivery_id);
  WHEN OTHERS THEN
    ROLLBACK;
    RAISE;
END;
/

CREATE OR REPLACE PROCEDURE compute_farmer_payment (
  p_farmer_id IN VARCHAR2, p_period_start IN DATE,
  p_period_end IN DATE, p_net_amount OUT NUMBER
) IS
  v_gross NUMBER(12,2) := 0;
  CURSOR c_deliveries IS
    SELECT weight_kg, grade FROM DELIVERY
    WHERE farmer_id = p_farmer_id
      AND delivery_date BETWEEN p_period_start AND p_period_end;
BEGIN
  FOR r IN c_deliveries LOOP
    v_gross := v_gross + fn_quality_adjust(r.weight_kg, r.grade);
  END LOOP;
  p_net_amount := ROUND(v_gross * 0.95, 2);
END;
/

CREATE OR REPLACE PROCEDURE create_payment_batch (
  p_batch_id IN VARCHAR2, p_period_start IN DATE, p_period_end IN DATE
) IS
  v_net NUMBER(12,2);
  v_gross NUMBER(12,2);
  v_deductions NUMBER(12,2);
  v_pay_id VARCHAR2(10);
  v_seq NUMBER := 0;
  CURSOR c_farmers IS
    SELECT DISTINCT farmer_id FROM DELIVERY
    WHERE delivery_date BETWEEN p_period_start AND p_period_end
    ORDER BY farmer_id;
BEGIN
  INSERT INTO PAYMENT_BATCH (batch_id, period_start, period_end, status)
  VALUES (p_batch_id, p_period_start, p_period_end, 'OPEN');
  FOR f IN c_farmers LOOP
    v_seq := v_seq + 1;
    v_pay_id := 'P' || LPAD(v_seq, 4, '0');
    compute_farmer_payment(f.farmer_id, p_period_start, p_period_end, v_net);
    SELECT NVL(SUM(fn_quality_adjust(weight_kg, grade)), 0)
      INTO v_gross FROM DELIVERY
      WHERE farmer_id = f.farmer_id
        AND delivery_date BETWEEN p_period_start AND p_period_end;
    v_deductions := ROUND(v_gross * 0.05, 2);
    INSERT INTO PAYMENT (payment_id, batch_id, farmer_id, gross_amount, deductions, net_amount)
    VALUES (v_pay_id, p_batch_id, f.farmer_id, v_gross, v_deductions, v_net);
  END LOOP;
  COMMIT;
EXCEPTION
  WHEN DUP_VAL_ON_INDEX THEN
    RAISE_APPLICATION_ERROR(-20005, 'Batch ID already exists: ' || p_batch_id);
  WHEN OTHERS THEN
    ROLLBACK;
    RAISE;
END;
/