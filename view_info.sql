-- view_info.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT === View Account Information ===
ACCEPT p_acc NUMBER PROMPT 'Enter account number: '

COLUMN account_no   HEADING 'ACC NO'
COLUMN holder_name  HEADING 'NAME'
COLUMN phone        HEADING 'PHONE'
COLUMN opened_on    HEADING 'OPENED ON'
COLUMN balance      HEADING 'BALANCE'

SELECT account_no, holder_name, phone, opened_on, balance
FROM accounts
WHERE account_no = &p_acc;

PROMPT
PAUSE Press Enter to return to menu...
@@menu
