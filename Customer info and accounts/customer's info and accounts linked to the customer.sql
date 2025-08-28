 --Create a package named pkg_customer_info that includes:
--A procedure get_customer_details(p_cust_id IN VARCHAR2) that prints the customer's name, type, and email.
--
--A function get_account_count(p_cust_id IN VARCHAR2) that returns the number of accounts linked to the customer.
--
--Tables to refer: CI_CUSTOMER, CI_ACCT

CREATE OR REPLACE PACKAGE pkg_customer_info AS
    PROCEDURE get_customer_details(p_per_id IN VARCHAR2);
    FUNCTION get_account_count(p_PER_id IN VARCHAR2) RETURN NUMBER;
END pkg_customer_info;
/
CREATE OR REPLACE PACKAGE BODY pkg_customer_info AS
    PROCEDURE get_customer_details(p_per_id IN VARCHAR2) IS
    v_entity_name CI_PER_NAME.ENTITY_NAME%TYPE;
    v_per_type CI_PER.PER_OR_BUS_FLG%TYPE;
    v_emailid CI_PER.EMAILID%TYPE;
    v_acct CI_ACCT_PER.ACCT_ID%TYPE;
    BEGIN 
        SELECT PN.ENTITY_NAME, P.PER_OR_BUS_FLG, P.EMAILID , A.ACCT_ID
        INTO v_entity_name, v_per_type, v_emailid, v_acct
        FROM CI_PER P 
        JOIN CI_PER_NAME PN ON PN.PER_ID = P.PER_ID
        JOIN CI_ACCT_PER A ON P.PER_ID = A.PER_ID
        WHERE P.PER_ID = P_PER_ID;
        
        DBMS_OUTPUT.PUT_LINE('entity_name: ' || v_entity_name || ', ' || 'per_type: ' || v_per_type || ', '|| 'emailid: ' || v_emailid ||', ' || 'Account Number: ' || V_ACCT );
    
    EXCEPTION 
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('No customer found with PER_ID = ' || p_per_id);
        WHEN TOO_MANY_ROWS THEN
            DBMS_OUTPUT.PUT_LINE('Multiple customers found with PER_ID = ' || p_per_id);
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        
    END get_customer_details;
    
    FUNCTION get_account_count(p_per_id IN VARCHAR2) RETURN NUMBER IS

        v_count NUMBER;
--        v_acct CI_ACCT_PER.ACCT_ID%TYPE;
    BEGIN
        SELECT COUNT(A.ACCT_ID )
        INTO v_count
        FROM CI_ACCT_PER A 
        JOIN CI_PER P
        ON P.PER_ID = A.PER_ID
        WHERE P.PER_ID = P_PER_ID;
--        GROUP BY A.ACCT_ID;
        
        RETURN v_count; 
--        RETURN v_acct;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in get_account_count: ' || SQLERRM);
            RETURN 0;

    END get_account_count;
END pkg_customer_info;
/
SET SERVEROUTPUT ON;

DECLARE
    v_count NUMBER;
--    v_acct CI_ACCT_PER.ACCT_ID%TYPE;

BEGIN
    pkg_customer_info.get_customer_details('5933295700');
    
    v_count := pkg_customer_info.get_account_count('5933295700');
    DBMS_OUTPUT.PUT_LINE('Account Count: ' || v_count ); 
END;
/

