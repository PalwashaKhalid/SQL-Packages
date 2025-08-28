--?? 4. Package to Generate Reports
--Write a package pkg_reports that includes:
--A procedure generate_account_report(p_cust_id IN VARCHAR2) that prints all accounts, bill totals, and total payments for the customer.

CREATE OR REPLACE PACKAGE pkg_reports   AS
    PROCEDURE generate_account_report(p_per_id IN VARCHAR2);
END pkg_reports; 
/


CREATE OR REPLACE PACKAGE BODY pkg_reports   AS
    PROCEDURE generate_account_report(p_per_id IN VARCHAR2)     IS
        v_acct CI_ACCT_PER.ACCT_ID%TYPE;
        v_total_pay NUMBER;
    BEGIN
        FOR I IN (
            SELECT A.ACCT_ID , 
            NVL((SELECT SUM(P.PAY_AMT) FROM CI_PAY P WHERE A.ACCT_ID = P.ACCT_ID), 0 ) TOTAL_PAYMENT
            FROM ci_acct_per A
            WHERE PER_ID = P_PER_ID
        ) LOOP
        
        DBMS_OUTPUT.PUT_LINE('TOTAL PAYMENT MADE BY PERSON ' || P_PER_ID || ' FROM ACCOUNT NO ' || I.ACCT_ID || ' : ' ||I.TOTAL_PAYMENT );
         
        END LOOP;
    END;
END pkg_reports; 
/

SET SERVEROUTPUT ON;

BEGIN
    pkg_reports.generate_account_report(1995073511);
END;
/
