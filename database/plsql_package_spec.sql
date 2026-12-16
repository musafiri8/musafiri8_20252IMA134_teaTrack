CREATE OR REPLACE PACKAGE pkg_tea_ops AS
  PROCEDURE record_delivery (
    p_delivery_id IN VARCHAR2, p_farmer_id IN VARCHAR2, p_shed_id IN VARCHAR2,
    p_delivery_date IN DATE, p_weight_kg IN NUMBER, p_grade IN VARCHAR2);
  PROCEDURE compute_farmer_payment (
    p_farmer_id IN VARCHAR2, p_period_start IN DATE,
    p_period_end IN DATE, p_net_amount OUT NUMBER);
  PROCEDURE create_payment_batch (
    p_batch_id IN VARCHAR2, p_period_start IN DATE, p_period_end IN DATE);
  FUNCTION fn_quality_adjust (p_weight_kg IN NUMBER, p_grade IN VARCHAR2) RETURN NUMBER;
  FUNCTION fn_farmer_balance (p_farmer_id IN VARCHAR2) RETURN NUMBER;
END pkg_tea_ops;
/