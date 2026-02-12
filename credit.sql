-- credit.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT === Credit (Deposit) ===
ACCEPT p_acc NUMBER PROMPT 'Enter account number: '
ACCEPT p_amt NUMBER PROMPT 'Enter amount: '
ACCEPT p_rem PROMPT 'Remark (optional): '

DECLARE
  v_txn_id NUMBER;
  v_cnt    NUMBER;
  v_amt    NUMBER := TO_NUMBER('&p_amt');
BEGIN
  SELECT COUNT(*) INTO v_cnt FROM accounts WHERE account_no = &p_acc;
  IF v_cnt = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Error: Account does not exist.');
    RETURN;
  END IF;

  UPDATE accounts SET balance = balance + v_amt WHERE account_no = &p_acc;

  v_txn_id := next_id('TRANSACTIONS','TXN_ID');
  INSERT INTO transactions(txn_id, account_no, txn_type, amount, remark)
  VALUES (v_txn_id, &p_acc, 'CR', v_amt, CASE WHEN '&p_rem' IS NULL THEN 'Credit' ELSE '&p_rem' END);

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Credited '||v_amt||' to account '||&p_acc);
END;
/

PROMPT
PAUSE Press Enter to return to menu...
@@menu
