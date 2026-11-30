SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE INCREASE_DEPT_PAY (
    p_dno       IN STAFF.DNO%TYPE,
    p_percentage IN NUMBER
)
IS
BEGIN
    UPDATE STAFF
       SET BASICPAY = BASICPAY + (BASICPAY * p_percentage / 100)
     WHERE DNO = p_dno;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No staff found for department ' || p_dno || '.');
    ELSE
        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' staff member(s) received a ' ||
                             p_percentage || '% pay increase.');
    END IF;
END;
/

DECLARE
    v_dno NUMBER := &department_number;
    v_percentage NUMBER := &percentage_increase;
BEGIN
    INCREASE_DEPT_PAY(v_dno, v_percentage);
    COMMIT;
END;
/
