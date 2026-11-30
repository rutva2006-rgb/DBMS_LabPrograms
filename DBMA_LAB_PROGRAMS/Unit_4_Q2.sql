SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE SEARCH_STAFF (
    p_sid  IN  STAFF.SID%TYPE,
    p_name OUT STAFF.SNAME%TYPE
)
IS
BEGIN
    SELECT SNAME
      INTO p_name
      FROM STAFF
     WHERE SID = p_sid;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Staff ID ' || p_sid || ' is not present.');
END;
/

DECLARE
    v_sid  NUMBER := &staff_id;
    v_name STAFF.SNAME%TYPE;
BEGIN
    SEARCH_STAFF(v_sid, v_name);
    DBMS_OUTPUT.PUT_LINE('Staff found. Name: ' || v_name);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
