CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    balance DECIMAL(10,2)
);
INSERT INTO bank_accounts
(account_id,account_holder,balance)
VALUES
(1,'Sarthak Pawar',10000.00),
(2,'Shruti Pawar',5000.00);
SELECT * FROM bank_accounts;
START TRANSACTION;
UPDATE bank_accounts
SET balance = balance - 2000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 2000
WHERE account_id = 2;
SELECT  * FROM  bank_accounts;
COMMIT;
ROLLBACK;
SELECT  * FROM  bank_accounts;
