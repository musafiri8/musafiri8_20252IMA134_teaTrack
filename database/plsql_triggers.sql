-- Trigger 1: Validate delivery (weight > 0, date not future, grade valid)
CREATE OR REPLACE TRIGGER trg_delivery_validate
BEFORE INSERT OR UPDATE ON DELIVERY
FOR EACH ROW
BEGIN
  IF :NEW.weight_kg IS NULL OR :NEW.weight_kg <= 0 THEN
    RAISE_APPLICATION_ERROR(-20010, 'Trigger: weight_kg must be > 0');
  END IF;

  IF :NEW.delivery_date > SYSDATE THEN
    RAISE_APPLICATION_ERROR(-20011, 'Trigger: delivery_date cannot be in the future');
  END IF;

  IF :NEW.grade NOT IN ('A','B','C') THEN
    RAISE_APPLICATION_ERROR(-20012, 'Trigger: invalid grade ' || :NEW.grade);
  END IF;
END;
/

-- Trigger 2: Audit DELIVERY changes
CREATE OR REPLACE TRIGGER trg_delivery_audit
AFTER INSERT OR UPDATE OR DELETE ON DELIVERY
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    pkg_audit.log_action('DELIVERY', 'INSERT', NULL,
      'ID=' || :NEW.delivery_id || ' Farmer=' || :NEW.farmer_id ||
      ' Weight=' || :NEW.weight_kg || ' Grade=' || :NEW.grade);
  ELSIF UPDATING THEN
    pkg_audit.log_action('DELIVERY', 'UPDATE',
      'OldWeight=' || :OLD.weight_kg || ' OldGrade=' || :OLD.grade,
      'NewWeight=' || :NEW.weight_kg || ' NewGrade=' || :NEW.grade);
  ELSIF DELETING THEN
    pkg_audit.log_action('DELIVERY', 'DELETE',
      'ID=' || :OLD.delivery_id || ' Weight=' || :OLD.weight_kg, NULL);
  END IF;
END;
/

-- Trigger 3: Audit PAYMENT changes
CREATE OR REPLACE TRIGGER trg_payment_audit
AFTER INSERT OR UPDATE OR DELETE ON PAYMENT
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    pkg_audit.log_action('PAYMENT', 'INSERT', NULL,
      'Payment=' || :NEW.payment_id || ' Farmer=' || :NEW.farmer_id ||
      ' Net=' || :NEW.net_amount);
  ELSIF UPDATING THEN
    pkg_audit.log_action('PAYMENT', 'UPDATE',
      'OldNet=' || :OLD.net_amount, 'NewNet=' || :NEW.net_amount);
  ELSIF DELETING THEN
    pkg_audit.log_action('PAYMENT', 'DELETE',
      'Payment=' || :OLD.payment_id || ' Net=' || :OLD.net_amount, NULL);
  END IF;
END;
/

-- Trigger 4: Block double payment in the same batch for the same farmer
CREATE OR REPLACE TRIGGER trg_block_double_payment
BEFORE INSERT ON PAYMENT
FOR EACH ROW
DECLARE
  v_count NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_count FROM PAYMENT
  WHERE batch_id = :NEW.batch_id AND farmer_id = :NEW.farmer_id;
  IF v_count > 0 THEN
    RAISE_APPLICATION_ERROR(-20013,
      'Trigger: double payment blocked for farmer ' || :NEW.farmer_id ||
      ' in batch ' || :NEW.batch_id);
  END IF;
END;
/

-- Trigger 5: Restriction rule  no deliveries older than 30 days (if inserted after the fact)
CREATE OR REPLACE TRIGGER trg_restrict_delivery_window
BEFORE INSERT ON DELIVERY
FOR EACH ROW
BEGIN
  IF :NEW.delivery_date < SYSDATE - 30 THEN
    RAISE_APPLICATION_ERROR(-20014,
      'Restriction: delivery_date cannot be older than 30 days');
  END IF;
END;
/