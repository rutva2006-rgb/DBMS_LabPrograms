
SET SERVEROUTPUT ON;

DECLARE
    v_loan_amount NUMBER(12,2) := &loan_amount;
    v_annual_rate NUMBER(5,2)  := &annual_rate;
    v_years       NUMBER(5,2)  := &number_of_years;
    v_interest    NUMBER(12,2);
BEGIN
    v_interest := (v_loan_amount * v_annual_rate * v_years) / 100;

    DBMS_OUTPUT.PUT_LINE('Loan Amount   : Rs. ' || v_loan_amount);
    DBMS_OUTPUT.PUT_LINE('Annual Rate   : ' || v_annual_rate || '%');
    DBMS_OUTPUT.PUT_LINE('Number of Years: ' || v_years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest: Rs. ' || ROUND(v_interest, 2));
EXCEPTION
    WHEN VALUE_ERROR THEN
        DBMS_OUTPUT.PUT_LINE('Please enter valid numeric values.');
END;
/
