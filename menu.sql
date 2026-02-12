-- menu.sql
SET SERVEROUTPUT ON
SET VERIFY OFF
CLEAR SCREEN

PROMPT ===========================================
PROMPT           SIMPLE BANK SYSTEM (10g)
PROMPT ===========================================
PROMPT  1. Create Account
PROMPT  2. View Account Information
PROMPT  3. View Statement
PROMPT  4. Credit (Deposit)
PROMPT  5. Debit (Withdraw)
PROMPT  0. Exit
PROMPT -------------------------------------------
ACCEPT opt CHAR PROMPT 'Enter option (0-5): '

-- Route to the right script using NEW_VALUE trick
COLUMN next_script NEW_VALUE nxt
SELECT CASE TRIM('&opt')
         WHEN '1' THEN 'create_account'
         WHEN '2' THEN 'view_info'
         WHEN '3' THEN 'view_statement'
         WHEN '4' THEN 'credit'
         WHEN '5' THEN 'debit'
         WHEN '0' THEN 'bye'
         ELSE 'menu'
       END AS next_script
FROM dual;

-- Chain to the chosen script
@@&nxt
