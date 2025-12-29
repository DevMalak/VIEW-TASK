CREATE DATABASE BankingSystem1;


USE BankingSystem1;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(15),
    SSN CHAR(9)
);

CREATE TABLE Account (
    AccountID INT PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customer(CustomerID),
    Balance DECIMAL(10, 2),
    AccountType VARCHAR(50),
    Status VARCHAR(20)
);

CREATE TABLE [Transaction] (
    TransactionID INT PRIMARY KEY,
    AccountID INT FOREIGN KEY REFERENCES Account(AccountID),
    Amount DECIMAL(10, 2),
    Type VARCHAR(10), -- Deposit, Withdraw
    TransactionDate DATETIME
);

CREATE TABLE Loan (
    LoanID INT PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customer(CustomerID),
    LoanAmount DECIMAL(12, 2),
    LoanType VARCHAR(50),
    Status VARCHAR(20)
);


INSERT INTO Customer VALUES
(1, 'John Doe', 'john@email.com', '555-1234', '123456789'),
(2, 'Jane Smith', 'jane@email.com', '555-5678', '987654321');

select*from Customer;

INSERT INTO Account VALUES
(101, 1, 5000.00, 'Savings', 'Active'),
(102, 2, 1200.50, 'Checking', 'Inactive');

select*from Account;


INSERT INTO [Transaction] VALUES
(1001, 101, 500.00, 'Deposit', DATEADD(DAY, -10, GETDATE())),
(1002, 101, 200.00, 'Withdraw', DATEADD(DAY, -40, GETDATE())),
(1003, 102, 300.00, 'Deposit', DATEADD(DAY, -5, GETDATE()));

select*from  [Transaction];

INSERT INTO Loan VALUES
(201, 1, 15000.00, 'Home Loan', 'Approved'),
(202, 2, 8000.00, 'Car Loan', 'Pending');

select*from Loan;

-------1. Customer Service View
--------JOIN Type: INNER JOIN

CREATE VIEW vw_CustomerService AS
SELECT 
    c.FullName,
    c.Phone,
    a.Status AS AccountStatus
FROM Customer c
INNER JOIN Account a                    -- INNER JOIN: returns only customers with accounts
    ON c.CustomerID = a.CustomerID;
	 
	 -------Show view results

	select*from vw_CustomerService;

	---------2. Finance Department View
-----------JOIN Type: NONE (Single Table View)

CREATE VIEW vw_FinanceDepartment AS
SELECT 
    AccountID,
    Balance,
    AccountType
FROM Account;             -- No JOIN used (single table)


------show view results  AccontID,Balance,AccountType
select*from vw_FinanceDepartment;


-----3. Loan Officer View

-----JOIN Type: NONE (Single Table View)

CREATE VIEW vw_LoanOfficer AS
SELECT 
    LoanID,
    CustomerID,
    LoanAmount,
    LoanType,
    Status
FROM Loan;  

 ------show view results loanID,CustomerID,LoanAmount,LoanType ,Status.
	select*from vw_LoanOfficer;


	-----4. Transaction Summary View (Last 30 Days)

CREATE VIEW vw_TransactionSummary AS
SELECT 
TransactionDate,
AccountID,
Amount
FROM [Transaction]
WHERE TransactionDate >= DATEADD(DAY, -30, GETDATE());  

-------show view results AccountID,Amount

SELECT * FROM vw_TransactionSummary;


