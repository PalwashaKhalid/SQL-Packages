--? 2. Create a Package to Handle Bill Payments
--Create a package pkg_bill_payment to include:
--A procedure record_payment(p_acct_id IN VARCHAR2, p_amount IN NUMBER) that inserts a payment record in CI_PAY.
--A function get_total_paid(p_acct_id IN VARCHAR2) that returns the total payments made for the account.
--Tables to refer: CI_PAY, CI_ACCT

CREATE OR REPLACE PACKAGE pkg_bill_payment AS
    PROCEDURE record_payment(p_acct_id IN VARCHAR2, p_amt IN NUMBER);
    FUNCTION get_total_paid(p_acct_id IN NUMBER) RETURN NUMBER; 
END pkg_bill_payment;
/

CREATE OR REPLACE PACKAGE BODY pkg_bill_payment AS
    PROCEDURE record_payment(p_acct_id IN VARCHAR2, p_amt IN NUMBER) IS
        v_pay_id CI_PAY.PAY_ID%TYPE := to_char(sysdate, 'yyyymmdd');
        v_pay_evnt CI_PAY.PAY_EVENT_ID%TYPE := to_char(sysdate, 'yyyymmdd'); 
    BEGIN
        INSERT INTO CI_PAY(
            PAY_ID,
            PAY_EVENT_ID,
            CAN_RSN_CD,
            CURRENCY_CD,
            ACCT_ID,
            PAY_STATUS_FLG,
            PAY_AMT,
            VERSION,
            NON_CIS_NAME,
            NON_CIS_REF_NBR,
            NON_CIS_COMMENT,
            MATCH_TYPE_CD,
            MATCH_VAL,
            ILM_DT,
            ILM_ARCH_SW)
        VALUES (
            V_PAY_ID ,
            V_PAY_EVNT,
            NULL,                    -- CAN_RSN_CD
            'USD',                   -- CURRENCY_CD (defaulted to USD)
            p_acct_id,               -- ACCT_ID
            'A',                     -- PAY_STATUS_FLG (e.g., 'A' for Active)
            p_amt,                -- PAY_AMT
            1,                       -- VERSION
            NULL,                    -- NON_CIS_NAME
            NULL,                    -- NON_CIS_REF_NBR
            NULL,                    -- NON_CIS_COMMENT
            NULL,                    -- MATCH_TYPE_CD
            NULL,                    -- MATCH_VAL
            NULL,                    -- ILM_DT
            'N'                      -- ILM_ARCH_SW ('N' = Not Archived)
    );
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('PAYMENT SUCCEFULLY RECORDED FOR ACCOUNT ID: ' || p_acct_id || ',' || 'AMOUNT: ' || p_amt);
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('ERROR' || SQLERRM);
            
    END record_payment;
    
    FUNCTION get_total_paid(p_acct_id IN NUMBER) RETURN NUMBER IS
        v_total_amt NUMBER;
    BEGIN
        SELECT SUM(PAY_AMT)
        INTO v_total_amt
        FROM CI_PAY
        WHERE ACCT_ID = p_acct_id;
        
    RETURN 
        v_total_amt;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        RETURN 0;
        
    END get_total_paid; 
END pkg_bill_payment;
/

SET SERVEROUTPUT ON;
DECLARE 
    v_total_amt NUMBER;
    v_acct NUMBER := 2857866962;
BEGIN
--    pkg_bill_payment.record_payment(2857866962, 2500);
    v_total_amt := pkg_bill_payment.get_total_paid(V_ACCT);
    DBMS_OUTPUT.PUT_LINE('TOTAL AMOUNT: ' || V_ACCT || ': ' || v_total_amt);
END;
/
