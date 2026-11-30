
SET SERVEROUTPUT ON;

BEGIN
    UPDATE STAFF
       SET BASICPAY = BASICPAY * 1.10
     WHERE DNO = 10;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT ||
            ' staff member(s) in department 10 received a 10% pay increase.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff records found in department 10.');
    END IF;

    COMMIT;
END;
/
