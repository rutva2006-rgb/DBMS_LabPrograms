
SET SERVEROUTPUT ON;

DECLARE
    v_dno STAFF.DNO%TYPE := &department_number;
    e_dept_not_available EXCEPTION;
    v_count NUMBER := 0;

    CURSOR c_staff IS
        SELECT *
          FROM STAFF
         WHERE DNO = v_dno;
BEGIN
    FOR rec IN c_staff LOOP
        INSERT INTO STAFF_BACKUP
            (SID, SNAME, DNO, DNAME, GENDER, AGE, BASICPAY)
        VALUES
            (rec.SID, rec.SNAME, rec.DNO, rec.DNAME,
             rec.GENDER, rec.AGE, rec.BASICPAY);

        v_count := v_count + 1;
    END LOOP;

    IF v_count = 0 THEN
        RAISE e_dept_not_available;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(v_count ||
        ' staff record(s) copied to STAFF_BACKUP for department ' || v_dno || '.');
EXCEPTION
    WHEN e_dept_not_available THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('DEPT_NOT_AVAILABLE: no staff found for department ' || v_dno || '.');
END;
/
