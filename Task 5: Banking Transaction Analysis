CREATE DATABASE BANK_DB;
USE BANK_DB;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    account_type VARCHAR(30),
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2) CHECK (amount > 0),
    transaction_date DATE,
    branch VARCHAR(30)
);

INSERT INTO transactions
(transaction_id, customer_name, account_type, transaction_type, amount, transaction_date, branch)
VALUES
(1, 'Sanjay', 'Savings', 'Deposit', 20000, '2025-01-15', 'Chennai'),
(2, 'sugu', 'Current', 'Withdrawal', 12000, '2025-02-10', 'Vellore'),
(3, 'dinesh', 'Savings', 'Deposit', 25000, '2025-03-20', 'Chennai'),
(4, 'mona', 'Current', 'Withdrawal', 18000, '2025-04-12', 'Bangalore'),
(5, 'Priya', 'Savings', 'Deposit', 15000, '2025-05-18', 'Vellore'),
(6, 'pavi', 'Current', 'Withdrawal', 22000, '2025-06-25', 'Chennai'),
(7, 'vanan', 'Savings', 'Deposit', 30000, '2025-07-14', 'Bangalore'),
(8, 'shalini', 'Current', 'Withdrawal', 10000, '2025-08-22', 'Chennai');

select upper(customer_name) from transactions;
select customer_name,month(transaction_date) AS transaction_month,year(transaction_date) AS transaction_year FROM transactions;
select * from transactions where amount > 10000;
select branch,SUM(amount) AS total_amount from transactions group by branch;
select branch,AVG(amount) AS average_amount from transactions group by branch having avg(amount) > 15000;
select transaction_type, COUNT(transaction_id) AS total_transactions from transactions group by transaction_type;
select branch,sum(amount) as total_transactions from transactions group by branch order by total_transactions desc;
select customer_name from transactions where customer_name like '%n';
drop table transactions;
