-- setup.sql
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT Creating BANK schema objects...

-- ACCOUNTS
CREATE TABLE accounts (
  account_no    NUMBER PRIMARY KEY,
  holder_name   VARCHAR2(100) NOT NULL,
  phone         VARCHAR2(20),
  opened_on     DATE DEFAULT SYSDATE NOT NULL,
  balance       NUMBER(12,2) DEFAULT 0 NOT NULL
);

-- TRANSACTIONS
CREATE TABLE transactions (
  txn_id     NUMBER PRIMARY KEY,
  account_no NUMBER NOT NULL,
  txn_type   CHAR(2) CHECK (txn_type IN ('CR','DR')),
  amount     NUMBER(12,2) CHECK (amount >= 0),
  txn_time   DATE DEFAULT SYSDATE NOT NULL,
  remark     VARCHAR2(200),
  CONSTRAINT fk_txn_acct FOREIGN KEY (account_no) REFERENCES accounts(account_no)
);

-- Simple helper for next IDs (avoids sequences for simplicity)
CREATE OR REPLACE FUNCTION next_id(p_table VARCHAR2, p_col VARCHAR2)
RETURN NUMBER IS
  v_sql   VARCHAR2(4000);
  v_id    NUMBER;
BEGIN
  v_sql := 'SELECT NVL(MAX('||p_col||'),0)+1 FROM '||p_table;
  EXECUTE IMMEDIATE v_sql INTO v_id;
  RETURN v_id;
END;
/

PROMPT Done. Tables: ACCOUNTS, TRANSACTIONS; Function: NEXT_ID
