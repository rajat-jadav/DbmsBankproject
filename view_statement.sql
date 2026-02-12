-- view_statement.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT === View Statement ===
ACCEPT p_acc NUMBER PROMPT 'Enter account number: '

COLUMN txn_id   HEADING 'TXN ID'
COLUMN txn_type HEADING 'TYPE'
COLUMN amount   HEADING 'AMOUNT'
COLUMN txn_time HEADING 'TIME'
COLUMN remark   HEADING 'REMARK'

PROMPT --- Account Info ---

SELECT account_no, holder_name, balance 
FROM accounts 
WHERE account_no = &p_acc;

PROMPT --- Transactions (latest first) ---

SELECT txn_id, txn_type, amount, txn_time, remark 
FROM transactions 
WHERE account_no = &p_acc 
ORDER BY txn_time DESC, txn_id DESC;

PROMPT
PAUSE Press Enter to return to menu...
@@menu
