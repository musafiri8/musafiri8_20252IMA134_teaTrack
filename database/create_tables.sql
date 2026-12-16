-- Phase IV: Create 3NF Tables inside AR_PDB_20252IMA134 as teatrack_user

CREATE TABLE COOPERATIVE (
    cooperative_id VARCHAR2(10) PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    district VARCHAR2(50) NOT NULL
);

CREATE TABLE SHED (
    shed_id VARCHAR2(10) PRIMARY KEY,
    location VARCHAR2(100) NOT NULL,
    cooperative_id VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_shed_coop FOREIGN KEY (cooperative_id) REFERENCES COOPERATIVE(cooperative_id)
);

CREATE TABLE FARMER (
    farmer_id VARCHAR2(10) PRIMARY KEY,
    name_code VARCHAR2(20) NOT NULL,
    shed_id VARCHAR2(10) NOT NULL,
    join_date DATE NOT NULL,
    CONSTRAINT fk_farmer_shed FOREIGN KEY (shed_id) REFERENCES SHED(shed_id)
);

CREATE TABLE GRADE_RATE (
    grade VARCHAR2(2) PRIMARY KEY,
    rate_per_kg NUMBER(10,2) NOT NULL,
    effective_date DATE NOT NULL
);

CREATE TABLE DELIVERY (
    delivery_id VARCHAR2(10) PRIMARY KEY,
    farmer_id VARCHAR2(10) NOT NULL,
    shed_id VARCHAR2(10) NOT NULL,
    delivery_date DATE NOT NULL,
    weight_kg NUMBER(8,2) NOT NULL,
    grade VARCHAR2(2) NOT NULL,
    CONSTRAINT fk_del_farmer FOREIGN KEY (farmer_id) REFERENCES FARMER(farmer_id),
    CONSTRAINT fk_del_shed FOREIGN KEY (shed_id) REFERENCES SHED(shed_id),
    CONSTRAINT fk_del_grade FOREIGN KEY (grade) REFERENCES GRADE_RATE(grade),
    CONSTRAINT chk_weight CHECK (weight_kg > 0)
);

CREATE TABLE PAYMENT_BATCH (
    batch_id VARCHAR2(10) PRIMARY KEY,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    status VARCHAR2(20) DEFAULT 'OPEN' NOT NULL
);

CREATE TABLE PAYMENT (
    payment_id VARCHAR2(10) PRIMARY KEY,
    batch_id VARCHAR2(10) NOT NULL,
    farmer_id VARCHAR2(10) NOT NULL,
    gross_amount NUMBER(12,2) NOT NULL,
    deductions NUMBER(12,2) DEFAULT 0,
    net_amount NUMBER(12,2) NOT NULL,
    CONSTRAINT fk_pay_batch FOREIGN KEY (batch_id) REFERENCES PAYMENT_BATCH(batch_id),
    CONSTRAINT fk_pay_farmer FOREIGN KEY (farmer_id) REFERENCES FARMER(farmer_id)
);

CREATE TABLE AUDIT_LOG (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR2(50) NOT NULL,
    action VARCHAR2(20) NOT NULL,
    user_name VARCHAR2(50) NOT NULL,
    action_time TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    old_value VARCHAR2(4000),
    new_value VARCHAR2(4000)
);
