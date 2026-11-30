
SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_departments IS
        SELECT DISTINCT DNO, DNAME
          FROM STAFF
         ORDER BY DNO;

    CURSOR c_staff(p_dno STAFF.DNO%TYPE) IS
        SELECT SID, SNAME, BASICPAY
          FROM STAFF
         WHERE DNO = p_dno
         ORDER BY SID;

    v_da       NUMBER(12,2);
    v_hra      NUMBER(12,2);
    v_pf       NUMBER(12,2);
    v_gross    NUMBER(12,2);
    v_dept_sum NUMBER(14,2);
BEGIN
    FOR dept IN c_departments LOOP
        v_dept_sum := 0;
        DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Department: ' ||
                             dept.DNAME || ' (DNO ' || dept.DNO || ')');

        FOR emp IN c_staff(dept.DNO) LOOP
            v_da := NVL(emp.BASICPAY,0) * 0.50;
            v_hra := NVL(emp.BASICPAY,0) * 0.15;
            v_pf := NVL(emp.BASICPAY,0) * 0.10;
            v_gross := NVL(emp.BASICPAY,0) + v_da + v_hra + 500 - v_pf;
            v_dept_sum := v_dept_sum + v_gross;

            DBMS_OUTPUT.PUT_LINE('SID: ' || emp.SID ||
                ', Name: ' || emp.SNAME ||
                ', Basic Pay: Rs. ' || emp.BASICPAY ||
                ', Gross Pay: Rs. ' || ROUND(v_gross,2));
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('Department Total Gross Pay: Rs. ' ||
                             ROUND(v_dept_sum,2));
    END LOOP;
END;
/
