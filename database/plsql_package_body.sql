CREATE OR REPLACE PACKAGE BODY pkg_tea_ops AS
  PROCEDURE record_delivery (
    p_delivery_id IN VARCHAR2, p_farmer_id IN VARCHAR2, p_shed_id IN VARCHAR2,
    p_delivery_date IN DATE, p_weight_kg IN NUMBER, p_grade IN VARCHAR2
  ) IS
  BEGIN
    INSERT INTO DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
    VALUES (p_delivery_id, p_farmer_id, p_shed_id, p_delivery_date, p_weight_kg, p_grade);
    COMMIT;
  END record_delivery;

  PROCEDURE compute_farmer_payment (
    p_farmer_id IN VARCHAR2, p_period_start IN DATE,
    p_period_end IN DATE, p_net_amount OUT NUMBER
  ) IS
    v_gross NUMBER(12,2) := 0;
  BEGIN
    SELECT NVL(SUM(fn_quality_adjust(weight_kg, grade)), 0)
      INTO v_gross FROM DELIVERY
      WHERE farmer_id = p_farmer_id
        AND delivery_date BETWEEN p_period_start AND p_period_end;
    p_net_amount := ROUND(v_gross * 0.95, 2);
  END compute_farmer_payment;

  PROCEDURE create_payment_batch (
    p_batch_id IN VARCHAR2, p_period_start IN DATE, p_period_end IN DATE
  ) IS
  BEGIN
    INSERT INTO PAYMENT_BATCH (batch_id, period_start, period_end, status)
    VALUES (p_batch_id, p_period_start, p_period_end, 'OPEN');
    COMMIT;
  END create_payment_batch;

  FUNCTION fn_quality_adjust (p_weight_kg IN NUMBER, p_grade IN VARCHAR2) RETURN NUMBER IS
    v_rate NUMBER(10,2);
  BEGIN
    SELECT rate_per_kg INTO v_rate FROM GRADE_RATE WHERE grade = p_grade;
    RETURN ROUND(p_weight_kg * v_rate, 2);
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RAISE_APPLICATION_ERROR(-20002, 'Invalid grade: ' || p_grade);
  END fn_quality_adjust;

  FUNCTION fn_farmer_balance (p_farmer_id IN VARCHAR2) RETURN NUMBER IS
    v_total NUMBER(12,2) := 0;
  BEGIN
    SELECT NVL(SUM(net_amount), 0) INTO v_total FROM PAYMENT
    WHERE farmer_id = p_farmer_id
      AND batch_id IN (SELECT batch_id FROM PAYMENT_BATCH WHERE status <> 'PAID');
    RETURN v_total;
  END fn_farmer_balance;
END pkg_tea_ops;
/