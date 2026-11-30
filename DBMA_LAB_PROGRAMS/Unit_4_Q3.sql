
SET SERVEROUTPUT ON;

CREATE OR REPLACE FUNCTION FIND_SQUARE (
    p_number IN NUMBER
) RETURN NUMBER
IS
BEGIN
    RETURN p_number * p_number;
END;
/

-- Execute using a separate PL/SQL block.
DECLARE
    v_number NUMBER := &number_to_square;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Square = ' || FIND_SQUARE(v_number));
END;
/

-- Execute on the SQL command line:
-- SELECT FIND_SQUARE(5) AS SQUARE_VALUE FROM DUAL;
