-- create_account.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT === Create Account ===
ACCEPT p_name  PROMPT 'Enter holder name: '
ACCEPT p_phone PROMPT 'Enter phone (optional): '
ACCEPT p_init  NUMBER PROMPT 'Initial deposit (0 if none): '

DECLARE
  v_acc_no  NUMBER;
  v_txn_id  NUMBER;
  v_init    NUMBER := NVL(TO_NUMBER('&p_init'),0);
BEGIN
  v_acc_no := next_id('ACCOUNTS','ACCOUNT_NO');

  INSERT INTO accounts(account_no, holder_name, phone, balance)
  VALUES (v_acc_no, '&p_name', '&p_phone', 0);

  IF v_init > 0 THEN
    UPDATE accounts SET balance = balance + v_init WHERE account_no = v_acc_no;

    v_txn_id := next_id('TRANSACTIONS','TXN_ID');
    INSERT INTO transactions(txn_id, account_no, txn_type, amount, remark)
    VALUES (v_txn_id, v_acc_no, 'CR', v_init, 'Initial deposit');
  END IF;

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Account created. Account No: '||v_acc_no);
END;
/

PROMPT
PAUSE Press Enter to return to menu...
@@menu
