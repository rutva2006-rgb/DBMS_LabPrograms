
SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    STUD_ID     NUMBER(6) PRIMARY KEY,
    STUD_NAME   VARCHAR2(50) NOT NULL,
    M1          NUMBER(3),
    M2          NUMBER(3),
    M3          NUMBER(3),
    M4          NUMBER(3),
    M5          NUMBER(3),
    TOTAL       NUMBER(4),
    PERCENTAGE  NUMBER(5,2),
    GRADE       VARCHAR2(2)
);

INSERT INTO STUDENT_MARKS (STUD_ID, STUD_NAME, M1, M2, M3, M4, M5)
VALUES (1, 'Rutva', 85, 90, 78, 88, 92);
COMMIT;

DECLARE
    v_stud_id   STUDENT_MARKS.STUD_ID%TYPE := &student_id;
    v_total     NUMBER(4);
    v_percentage NUMBER(5,2);
    v_grade     VARCHAR2(2);
    v_name      STUDENT_MARKS.STUD_NAME%TYPE;
BEGIN
    SELECT STUD_NAME, NVL(M1,0) + NVL(M2,0) + NVL(M3,0)
                     + NVL(M4,0) + NVL(M5,0)
      INTO v_name, v_total
      FROM STUDENT_MARKS
     WHERE STUD_ID = v_stud_id;

    v_percentage := v_total / 5;

    IF v_percentage >= 90 THEN
        v_grade := 'A+';
    ELSIF v_percentage >= 80 THEN
        v_grade := 'A';
    ELSIF v_percentage >= 70 THEN
        v_grade := 'B';
    ELSIF v_percentage >= 60 THEN
        v_grade := 'C';
    ELSIF v_percentage >= 40 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'F';
    END IF;

    UPDATE STUDENT_MARKS
       SET TOTAL = v_total,
           PERCENTAGE = v_percentage,
           GRADE = v_grade
     WHERE STUD_ID = v_stud_id;

    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total       : ' || v_total || ' / 500');
    DBMS_OUTPUT.PUT_LINE('Percentage  : ' || ROUND(v_percentage,2) || '%');
    DBMS_OUTPUT.PUT_LINE('Grade       : ' || v_grade);
    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student ID not found.');
END;
/
