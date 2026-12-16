CREATE OR REPLACE FUNCTION fn_quality_adjust (p_weight_kg IN NUMBER, p_grade IN VARCHAR2)
RETURN NUMBER IS
  v_rate NUMBER(10,2);
BEGIN
  IF p_weight_kg IS NULL OR p_weight_kg <= 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Invalid weight: must be > 0');
  END IF;
  SELECT rate_per_kg INTO v_rate FROM GRADE_RATE WHERE grade = p_grade;
  RETURN ROUND(p_weight_kg * v_rate, 2);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20002, 'Invalid grade: ' || p_grade);
END;
/

CREATE OR REPLACE FUNCTION fn_farmer_balance (p_farmer_id IN VARCHAR2)
RETURN NUMBER IS
  v_total NUMBER(12,2) := 0;
BEGIN
  SELECT NVL(SUM(net_amount), 0) INTO v_total FROM PAYMENT
  WHERE farmer_id = p_farmer_id
    AND batch_id IN (SELECT batch_id FROM PAYMENT_BATCH WHERE status <> 'PAID');
  RETURN v_total;
END;
/