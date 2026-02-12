-- debit.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT === Debit (Withdraw) ===
ACCEPT p_acc NUMBER PROMPT 'Enter account number: '
ACCEPT p_amt NUMBER PROMPT 'Enter amount: '
ACCEPT p_rem PROMPT 'Remark (optional): '

DECLARE
  v_txn_id NUMBER;
  v_bal    NUMBER;
  v_amt    NUMBER := TO_NUMBER('&p_amt');
BEGIN
  SELECT balance INTO v_bal FROM accounts WHERE account_no = &p_acc FOR UPDATE;

  IF v_amt <= 0 THEN
    DBMS_OUTPUT.PUT_LINE('Error: Amount must be > 0.');
    ROLLBACK;
    RETURN;
  END IF;

  IF v_bal < v_amt THEN
    DBMS_OUTPUT.PUT_LINE('Error: Insufficient balance. Current balance = '||v_bal);
    ROLLBACK;
    RETURN;
  END IF;

  UPDATE accounts SET balance = balance - v_amt WHERE account_no = &p_acc;

  v_txn_id := next_id('TRANSACTIONS','TXN_ID');
  INSERT INTO transactions(txn_id, account_no, txn_type, amount, remark)
  VALUES (v_txn_id, &p_acc, 'DR', v_amt, CASE WHEN '&p_rem' IS NULL THEN 'Debit' ELSE '&p_rem' END);

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Debited '||v_amt||' from account '||&p_acc);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Error: Account does not exist.');
    ROLLBACK;
END;
/

PROMPT
PAUSE Press Enter to return to menu...
@@menu
