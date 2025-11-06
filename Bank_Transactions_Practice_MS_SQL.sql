-- ============================================
-- 🏦 BANK TRANSACTIONS ANALYSIS (MS SQL PRACTICE WORKBOOK)
-- ============================================
-- Includes: Database setup + 30 practice questions as comments

-- 1️⃣ Create database
/*CREATE DATABASE BankDB;
GO
USE BankDB;
GO

-- 2️⃣ Drop tables if they exist
IF OBJECT_ID('dbo.Transactions', 'U') IS NOT NULL DROP TABLE dbo.Transactions;
IF OBJECT_ID('dbo.Accounts', 'U') IS NOT NULL DROP TABLE dbo.Accounts;
IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL DROP TABLE dbo.Customers;
GO

-- 3️⃣ Create tables
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name NVARCHAR(100),
    city NVARCHAR(50),
    join_date DATE,
    account_type NVARCHAR(20)
);

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    branch NVARCHAR(50),
    balance DECIMAL(12,2),
    open_date DATE
);

CREATE TABLE Transactions (
    txn_id INT PRIMARY KEY,
    account_id INT FOREIGN KEY REFERENCES Accounts(account_id),
    txn_date DATE,
    txn_type NVARCHAR(10),
    amount DECIMAL(12,2),
    mode NVARCHAR(30)
);
GO

-- 4️⃣ Insert data
INSERT INTO Customers (customer_id, name, city, join_date, account_type) VALUES
(101, 'Aman Sharma', 'Delhi', '2020-05-10', 'Savings'),
(102, 'Priya Singh', 'Mumbai', '2021-03-22', 'Current'),
(103, 'Rohan Das', 'Delhi', '2021-10-12', 'Savings'),
(104, 'Neha Verma', 'Pune', '2022-01-19', 'Current'),
(105, 'Arjun Mehta', 'Bangalore', '2019-12-05', 'Savings');

INSERT INTO Accounts (account_id, customer_id, branch, balance, open_date) VALUES
(2001, 101, 'Delhi', 85000, '2020-05-10'),
(2002, 102, 'Mumbai', 120000, '2021-03-22'),
(2003, 103, 'Delhi', 45000, '2021-10-12'),
(2004, 104, 'Pune', 200000, '2022-01-19'),
(2005, 105, 'Bangalore', 30000, '2019-12-05');

INSERT INTO Transactions (txn_id, account_id, txn_date, txn_type, amount, mode) VALUES
(5001, 2001, '2024-01-05', 'Credit', 20000, 'UPI'),
(5002, 2001, '2024-01-12', 'Debit', 15000, 'ATM'),
(5003, 2002, '2024-02-01', 'Debit', 25000, 'NetBanking'),
(5004, 2003, '2024-02-10', 'Credit', 30000, 'UPI'),
(5005, 2003, '2024-02-20', 'Debit', 20000, 'UPI'),
(5006, 2004, '2024-03-02', 'Credit', 50000, 'Cheque'),
(5007, 2005, '2024-03-15', 'Credit', 10000, 'ATM'),
(5008, 2005, '2024-04-01', 'Debit', 5000, 'UPI'),
(5009, 2001, '2024-04-10', 'Credit', 10000, 'NetBanking'),
(5010, 2002, '2024-05-05', 'Credit', 40000, 'UPI');
GO

-- ============================================
-- 💡 PRACTICE QUESTIONS
-- ============================================

-- 🟢 Level 1 - Basic SQL
-- 1. Display all customer names and their cities.
-- 2. Find all accounts with a balance greater than 50,000.
-- 3. Get all debit transactions above 10,000.
-- 4. List all customers from Delhi.
-- 5. Retrieve all transactions done via UPI.
-- 6. Find the total number of customers per account_type.
-- 7. Show all customers who joined in 2021 or later.
-- 8. Get the account IDs and their current balances.
-- 9. Count total transactions recorded.
-- 10. Retrieve all credit transactions made after March 2024.

-- 🟠 Level 2 - Intermediate
-- 11. Join Customers and Accounts to show customer name, branch, and balance.
-- 12. Find total credited amount and total debited amount per account.
-- 13. List customers with Current accounts and balances over ₹1,00,000.
-- 14. Find average account balance per branch.
-- 15. Display top 3 accounts by balance.
-- 16. Get customer name and total transaction amount (sum of debit + credit).
-- 17. Show customers who have done more than 2 transactions.
-- 18. Find all accounts that haven’t done any transaction.
-- 19. Retrieve the total UPI transaction volume.
-- 20. Identify which branch has the highest average account balance.

-- 🔵 Level 3 - Advanced
-- 21. Rank customers based on their account balance (highest first).
-- 22. Find customers whose balance is above the average balance of all customers.
-- 23. Show for each account: running total of transaction amounts (ordered by date).
-- 24. Using a CTE, get total credited and debited amount per customer.
-- 25. For each city, show the customer with the highest balance.
-- 26. Find month-wise total debit and credit volume.
-- 27. Identify customers who have never used UPI for transactions.
-- 28. Calculate percentage of debit vs credit transactions for each account.
-- 29. Display the most frequently used mode of transaction per customer.
-- 30. Find accounts whose balance dropped below 50,000 after all debits and credits are applied.*/
use BankDB
select * from Customers;
select * from Accounts;
select * from Transactions;

-- 1. Display all customer names and their cities.
    select name, city from Customers;

--2.  Find all accounts with a balance greater than 50,000.
    select * from Accounts
    where balance > 50000;

-- 3. Get all debit transactions above 10,000.
    select * from transactions
    where amount > 10000;

-- 4. List all customers from Delhi.
    select * from Customers
        where city = 'Delhi'

-- 5. Retrieve all transactions done via UPI.
    select * from Transactions
        where mode = 'UPI'

-- 6. Find the total number of customers per account_type.
    select account_type, count(*) as Total_cust_per_account from Customers
    group by account_type;

-- 7. Show all customers who joined in 2021 or later.
    select * from customers
        where year(join_date) >= 2021

-- 8. Get the account IDs and their current balances.
    select account_id, balance from accounts;

-- 9. Count total transactions recorded.
    select count(*)as total_transactions from transactions;

-- 10. Retrieve all credit transactions made after March 2024.
    select * from transactions
        where txn_type = 'Credit' and month(txn_date) > 03;

-- 🟠 Level 2 - Intermediate
-- 11. Join Customers and Accounts to show customer name, branch, and balance.
    SELECT c.name, branch, balance FROM customers as c 
     join accounts as ac on c.customer_id = ac.customer_id;


-- 12. Find total credited amount and total debited amount per account.
        select account_id, txn_type, sum(amount) as Total_amount from Transactions
        group by account_id, txn_type



-- 13. List customers with Current accounts and balances over ₹1,00,000.
      select * from Customers c
        join Accounts a on c.customer_id = a.customer_id
            where balance > 100000 and account_type = 'Current';


-- 14. Find average account balance per branch.
    select branch, avg(balance) as AVG_balance from Accounts
        group by branch;


-- 15. Display top 3 accounts by balance.
    select top 3 account_id, balance from Accounts
        order by balance desc;



-- 16. Get customer name and total transaction amount (sum of debit + credit).
       select name, sum(amount) as Total_amount from Customers c 
         join Accounts a on c.customer_id = a.customer_id
         join Transactions t on a.account_id = t.account_id 
         group by name;


-- 17. Show customers who have done more than 2 transactions.
       select name from Customers c 
         join Accounts a on c.customer_id = a.customer_id
         join Transactions t on a.account_id = t.account_id 
         group by c.name
         having count(t.txn_id) >=  2




-- 18. Find all accounts that haven’t done any transaction.
        select t.account_id, txn_id from Accounts a 
        join Transactions t on a.account_id = t.account_id
        group by t.account_id, txn_id
        having count(txn_id) < 1



-- 19. Retrieve the total UPI transaction volume.
        select * from Transactions
        where mode = 'UPI'



-- 20. Identify which branch has the highest average account balance.
        select top 1 branch, round(avg(balance),2) as AVG_Balance from Accounts
        group by branch
        order by AVG_Balance;


        -- 🔵 Level 3 - Advanced
-- 21. Rank customers based on their account balance (highest first).
        select name, balance,
            rank () over ( order by balance desc) as Top_Balance
                from Customers c
                 inner join Accounts a on c.customer_id = a.customer_id



-- 22. Find customers whose balance is above the average balance of all customers.
        select name, balance
        from Customers c
                 inner join Accounts a on c.customer_id = a.customer_id
                 where balance > (select avg(balance) from Accounts);

-- 23. Show for each account: running total of transaction amounts (ordered by date).
        select account_id, txn_date,txn_type, amount,
        sum(CASE 
            WHEN txn_type = 'Credit' THEN amount
            WHEN txn_type = 'Debit' THEN -amount
            ELSE 0
        END
        ) over (partition by account_id order by txn_date 
                ) as Running_total from Transactions;               


-- 25. For each city, show the customer with the highest balance.
       with rank1 as 
        (select name, city, balance, 
            rank() over (partition by city order by balance desc) as rnk from Customers c 
            join Accounts a on c.customer_id = a.customer_id )
                select name, city, balance from rank1 
                    where rnk = 1


-- 26. Find month-wise total debit and credit volume.
        select DATENAME(Month,txn_date) as Months,    
        SUM(CASE WHEN txn_type = 'Credit' then amount  Else 0 END) as Credit,
        SUM(CASE WHEN txn_type = 'Debit'  then amount Else 0 END) as Debit
        from Transactions 
        group by DATENAME(Month,txn_date), month(txn_date)
        order by month(txn_date);
        

-- 27. Identify customers who have never used NET for transactions.
       select distinct name from Customers c 
         join Accounts a on c.customer_id = a.customer_id
         join Transactions t on a.account_id = t.account_id 
            where c.customer_id not in (select distinct a2.customer_id from Accounts a2
                join Transactions t2 on a.account_id = t2.account_id where t2.mode = 'UPI');

-- 28. Calculate percentage of debit vs credit transactions for each account.
           SELECT 
    account_id,
    ROUND(100.0 * SUM(CASE WHEN txn_type = 'Debit' THEN 1 ELSE 0 END) / COUNT(*), 2) AS debit_percent,
    ROUND(100.0 * SUM(CASE WHEN txn_type = 'Credit' THEN 1 ELSE 0 END) / COUNT(*), 2) AS credit_percent
FROM Transactions
GROUP BY account_id
ORDER BY account_id;


        
