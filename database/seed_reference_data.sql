-- Phase IV: Seed reference data

INSERT INTO COOPERATIVE VALUES ('C01', 'Kigali Tea Cooperative', 'Kigali');
INSERT INTO COOPERATIVE VALUES ('C02', 'Rwamagana Tea Cooperative', 'Rwamagana');

INSERT INTO SHED VALUES ('S01', 'Shed A - Kigali East', 'C01');
INSERT INTO SHED VALUES ('S02', 'Shed B - Kigali West', 'C01');
INSERT INTO SHED VALUES ('S03', 'Shed C - Rwamagana North', 'C02');
INSERT INTO SHED VALUES ('S04', 'Shed D - Rwamagana South', 'C02');
INSERT INTO SHED VALUES ('S05', 'Shed E - Kayonza', 'C02');

INSERT INTO GRADE_RATE VALUES ('A', 350.00, DATE '2026-01-01');
INSERT INTO GRADE_RATE VALUES ('B', 280.00, DATE '2026-01-01');
INSERT INTO GRADE_RATE VALUES ('C', 200.00, DATE '2026-01-01');

COMMIT;
