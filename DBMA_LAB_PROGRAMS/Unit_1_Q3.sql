SET SERVEROUTPUT ON;

CREATE TABLE STAFF (
    SID NUMBER(6) PRIMARY KEY,
    SNAME VARCHAR2(50),
    DNO NUMBER(4),
    DNAME VARCHAR2(50),
    GENDER VARCHAR2(10),
    AGE NUMBER(3),
    BASICPAY NUMBER(10,2)
);

INSERT INTO STAFF VALUES
(101, 'Rutva', 10, 'Accounts', 'FEMALE', 25, 30000);

INSERT INTO STAFF VALUES
(102, 'Mahek', 10, 'Accounts', 'FEMALE', 27, 42000);

COMMIT;

DECLARE
    v_sid       STAFF.SID%TYPE := 101;
    v_name      STAFF.SNAME%TYPE;
    v_basic     STAFF.BASICPAY%TYPE;
    v_da        NUMBER(10,2);
    v_hra       NUMBER(10,2);
    v_medical   NUMBER(10,2) := 500;
    v_pf        NUMBER(10,2);
    v_gross     NUMBER(12,2);

BEGIN
    SELECT SNAME, BASICPAY
    INTO v_name, v_basic
    FROM STAFF
    WHERE SID = v_sid;

    v_da := v_basic * 0.50;
    v_hra := v_basic * 0.15;
    v_pf := v_basic * 0.10;

    v_gross := v_basic + v_da + v_hra + v_medical - v_pf;

    DBMS_OUTPUT.PUT_LINE('Staff Name : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Basic Pay  : Rs. ' || v_basic);
    DBMS_OUTPUT.PUT_LINE('Gross Pay  : Rs. ' || ROUND(v_gross,2));

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID not found.');
END;
/