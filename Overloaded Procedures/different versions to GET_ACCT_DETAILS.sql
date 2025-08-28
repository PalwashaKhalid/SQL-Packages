--5. Package with Overloaded Procedures
--? Create a package PKG_ACCT_UTIL that has:
--GET_ACCT_DETAILS(p_acct_id IN VARCHAR2)
--Overloaded version: GET_ACCT_DETAILS(p_cust_id IN VARCHAR2, p_sa_type IN VARCHAR2)
--Each version should return account info based on different input types.
--Tables involved: CI_ACCOUNT, CI_CUSTOMER, CI_SA

CREATE OR REPLACE PACKAGE PKG_ACCT_UTIL AS
    PROCEDURE GET_ACCT_DETAILS(p_acct_id IN VARCHAR2);
    PROCEDURE GET_ACCT_DETAILS(p_per_id IN VARCHAR2, p_sa_type IN VARCHAR2);
END;
/

CREATE OR REPLACE PACKAGE BODY PKG_ACCT_UTIL AS
    PROCEDURE GET_ACCT_DETAILS(p_acct_id IN VARCHAR2) IS
    BEGIN
        FOR I IN (
            SELECT DISTINCT ACCT_ID, MAILING_PREM_ID
            FROM CI_ACCT
            WHERE ACCT_ID = P_ACCT_ID
        ) LOOP 
        DBMS_OUTPUT.PUT_LINE('ACCOUNT NO: ' || I.ACCT_ID);
        DBMS_OUTPUT.PUT_LINE('PREMISE ID: ' || I.MAILING_PREM_ID);
        END LOOP;
    END;
    
    PROCEDURE GET_ACCT_DETAILS(p_per_id IN VARCHAR2, p_sa_type IN VARCHAR2) IS
    BEGIN
        FOR I IN (
            SELECT DISTINCT A.PER_ID, S.SA_ID
            FROM CI_ACCT_PER A
            JOIN CI_SA S 
                ON S.ACCT_ID = A.ACCT_ID
            WHERE A.PER_ID =  p_per_id
                AND S.SA_TYPE_CD = p_sa_type
        ) LOOP 
--        DBMS_OUTPUT.PUT_LINE('ACCOUNT NO: ' || I.ACCT_ID);
        DBMS_OUTPUT.PUT_LINE('PERSON ID: ' || I.PER_ID);
--        DBMS_OUTPUT.PUT_LINE('PREMISE ID: ' || I.MAILING_PREM_ID);
        DBMS_OUTPUT.PUT_LINE('SA ID: ' || I.SA_ID);
        END LOOP;
    END;
    
END PKG_ACCT_UTIL;
/

SET SERVEROUTPUT ON;
BEGIN
  HR.PKG_ACCT_UTIL.GET_ACCT_DETAILS(p_per_id => '9386067769', p_sa_type => 'E-RES');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

