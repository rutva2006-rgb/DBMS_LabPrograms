
SET SERVEROUTPUT ON;

DECLARE
    v_count NUMBER := 0;
BEGIN
    FOR rec IN (
        SELECT SNAME, BASICPAY
          FROM STAFF
         ORDER BY BASICPAY DESC NULLS LAST, SID
         FETCH FIRST 3 ROWS ONLY
    ) LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(v_count || '. ' || rec.SNAME ||
                             ' - Rs. ' || rec.BASICPAY);
    END LOOP;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No staff records found.');
    END IF;
END;
/
