create database Project_Hossein
use Project_Hossein

-----------------------------------------------------------------------
---Customer------------------------------------------------------------

CREATE TABLE Customer (
CustomerID INT PRIMARY KEY,
CustomerAddress1 VARCHAR(30) not null,
CustomerAddress2 VARCHAR(30),
CustomerFirstName VARCHAR(30) not null,
CustomerMiddleInitial CHAR(1),
CustomerLastName VARCHAR(30) not null,
City VARCHAR(20) not null,
State CHAR(2) not null,
Zipcode CHAR(10) not null,
Email VARCHAR(40) not null,
HomePhone CHAR(10),
CellPhone CHAR(10) not null,
WorkPhone CHAR(10),
SSN CHAR(9) not null,
UserLoginID SMALLINT not null)

INSERT INTO Customer VALUES
(1001, '101 River Rd', 'Unit 2', 'Daniel', 'K', 'Miller', 'Boston', 'MA', '02108', 'daniel.miller@example.com', '555-2222', '555-1111', NULL, '123456788', 1),
(1002, '202 Maple St', NULL, 'Sophia', 'L', 'Davis', 'Seattle', 'WA', '98101', 'sophia.davis@example.com', NULL, '555-3333', '555-4444', '876543210', 2),
(1003, '303 Oak Ln', 'Apt 7C', 'Liam', 'M', 'Wilson', 'San Francisco', 'CA', '94105', 'liam.wilson@example.com', '555-4444', '555-5555', NULL, '555234567', 3),
(1004, '404 Pine St', 'Floor 3', 'Olivia', NULL, 'Anderson', 'Denver', 'CO', '80202', 'olivia.anderson@example.com', NULL, '555-6666', NULL, '777111222', 4),
(1005, '505 Birch Ave', NULL, 'James', NULL, 'Taylor', 'Austin', 'TX', '73301', 'james.taylor@example.com', NULL, '555-7777', '555-8888', '444666777', 5)

SELECT * FROM Customer

-----------------------------------------------------------------------------
---Employee------------------------------------------------------------------

CREATE TABLE Employee(
EmployeeID INT PRIMARY KEY,
EmployeeFirstName VARCHAR(25) not null,
EmployeeMiddleInitial CHAR(1),
EmployeeLastName VARCHAR(25) not null,  
EmployeeIsManager BIT not null)

INSERT INTO Employee VALUES
(1, 'Nina', 'R', 'Harper', 1),
(2, 'Jack', 'Q', 'Clark', 0),
(3, 'Mia', 'B', 'Taylor', 1),
(4, 'Ethan', 'C', 'Morgan', 0),
(5, 'Ava', 'S', 'Parker', 0)

SELECT * FROM Employee

------------------------------------------------------------------------------
---UserLogins-----------------------------------------------------------------

CREATE TABLE UserLogins (
UserLoginID SMALLINT PRIMARY KEY,
UserLogin CHAR(15) not null,
UserPassword VARCHAR(20) not null)

INSERT INTO UserLogins VALUES
(1, 'jane_doe', 'securepass123'),
(2, 'michael_jones', 'securepass234'),
(3, 'lisa_white', 'securepass345'),
(4, 'josh_brown', 'securepass456'),
(5, 'emily_black', 'securepass567')

SELECT * FROM UserLogins

-------------------------------------------------------------------------------
---TransactionLog--------------------------------------------------------------

CREATE TABLE TransactionLog (
TransactionID INT PRIMARY KEY,
TransactionDate DATETIME not null,
TransactionTypeID TINYINT not null,
TransactionAmount MONEY not null,
NewBalance MONEY,
AccountID INT not null,
CustomerID INT not null,
EmployeeID INT not null,
UserLoginID SMALLINT not null)

INSERT INTO TransactionLog VALUES
(1, '2024-08-01 09:00:00', 1, 150.00, 1200.00, 1, 1001, 1, 1),
(2, '2024-08-02 10:30:00', 2, 300.00, 1500.00, 2, 1002, 2, 2),
(3, '2024-08-03 11:00:00', 1, 200.00, 2350.00, 3, 1003, 3, 3),
(4, '2024-08-04 12:30:00', 2, 400.00, 3150.00, 4, 1004, 4, 4),
(5, '2024-08-05 14:00:00', 1, 500.00, 3650.00, 5, 1005, 5, 5)

SELECT * FROM TransactionLog

---------------------------------------------------------------------------------
---TransactionType---------------------------------------------------------------

CREATE TABLE TransactionType (
TransactionTypeID TINYINT PRIMARY KEY,
TransactionTypeName VARCHAR(10) not null,
TransactionTypeDescription VARCHAR(50) not null)

INSERT INTO TransactionType VALUES
(1, 'Credit', 'Adding money to an account'),
(2, 'Debit', 'Removing money from an account'),
(3, 'Transfer', 'Moving money between accounts'),
(4, 'Charge', 'Fee for account services'),
(5, 'Bonus', 'Reward or bonus added to account')

SELECT * FROM TransactionType

----------------------------------------------------------------------------------
---UserSecurityAnswers------------------------------------------------------------

CREATE TABLE UserSecurityAnswers (
UserLoginID SMALLINT PRIMARY KEY,
UserSecurityAnswer VARCHAR(25) not null,
UserSecurityQuestionID TINYINT not null)

INSERT INTO UserSecurityAnswers VALUES
(1, 'Miller', 1),
(2, 'Whiskers', 2),
(3, 'Green', 3),
(4, 'Toyota', 4),
(5, 'Max', 5)

SELECT * FROM UserSecurityAnswers

----------------------------------------------------------------------------------
---Account------------------------------------------------------------------------

CREATE TABLE Account (
AccountID INT PRIMARY KEY,
CurrentBalance INT not null,
AccountTypeID TINYINT not null,
AccountStatusTypeID TINYINT not null,
InterestSavingsRateID TINYINT not null)

INSERT INTO Account VALUES 
(1, 1200, 1, 1, 1),
(2, -4000, 2, 1, 2),
(3, 6700, 1, 2, 3),
(4, 2000, 2, 3, 4),
(5, 10500, 1, 1, 5)

SELECT * FROM Account

----------------------------------------------------------------------------------
---AccountType--------------------------------------------------------------------

CREATE TABLE AccountType (
AccountTypeID TINYINT PRIMARY KEY,
AccountTypeDescription VARCHAR(30) not null)

INSERT INTO AccountType VALUES
(1, 'Savings'),
(2, 'Checking')

SELECT * FROM AccountType

------------------------------------------------------------------------------------
---AccountStatusType----------------------------------------------------------------

CREATE TABLE AccountStatusType (
AccountStatusTypeID TINYINT PRIMARY KEY,
AccountStatusDescription VARCHAR(30) not null)

INSERT INTO AccountStatusType VALUES
(1, 'Active'),
(2, 'Dormant'),
(3, 'Frozen'),
(4, 'Closed'),
(5, 'Suspended')

SELECT * FROM AccountStatusType

------------------------------------------------------------------------------------
---LoginErrorLog--------------------------------------------------------------------

CREATE TABLE LoginErrorLog (
ErrorLogID INT PRIMARY KEY,
ErrorTime DATETIME not null,
FailedTransactionXML XML)

INSERT INTO LoginErrorLog VALUES
(1, '2024-08-01 09:30:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(2, '2024-08-02 10:45:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                          <UserLoginID>1</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(3, '2024-08-03 11:15:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(4, '2024-08-04 12:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>8</Code>
                                                            <Description>Expired Card </Description>
                                                            <Message> Your card has expired. Apply for a new one. </Message>
                                                      </Error>'),
(5, '2024-08-05 13:30:00', '<?xml version="1.0" encoding="utf-8"?>
                                <Error>
                                    <UserLoginID>2</UserLoginID>
                                    <Code>3</Code>
                                    <Description>Invalid PIN</Description>
                                    <Message>You have entered an invalid PIN. Please try again.</Message>
                                </Error>')

	


SELECT * FROM LoginErrorLog

------------------------------------------------------------------------------------
---UserSecurityQuestions------------------------------------------------------------

CREATE TABLE UserSecurityQuestions (
UserSecurityQuestionID TINYINT PRIMARY KEY,
UserSecurityQuestion VARCHAR(50) not null)

INSERT INTO UserSecurityQuestions VALUES
(1, 'What is the name of your favorite pet?'),
(2, 'What is the title of your favorite movie?'),
(3, 'What was the name of your childhood friend?'),
(4, 'What was the name of your first school?'),
(5, 'What is your favorite hobby?')

SELECT * FROM UserSecurityQuestions

------------------------------------------------------------------------------------
---OverDraftLog---------------------------------------------------------------------

CREATE TABLE OverDraftLog (
AccountID INT PRIMARY KEY,
OverDraftDate DATETIME not null,
OverDraftAmount MONEY not null,
OverDraftTransactionXML XML)

INSERT INTO OverDraftLog VALUES
(1, '2024-02-01', 60.00, '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(2, '2024-02-02', 80.00, '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                          <UserLoginID>1</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(3, '2024-02-03', 110.00, '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(4, '2024-02-04', 130.00, '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>8</Code>
                                                            <Description>Expired Card </Description>
                                                            <Message> Your card has expired. Apply for a new one. </Message>
                                                      </Error>'),
(5, '2024-02-05', 160.00,'<?xml version="1.0" encoding="utf-8"?>
                                <Error>
                                    <UserLoginID>2</UserLoginID>
                                    <Code>3</Code>
                                    <Description>Invalid PIN</Description>
                                    <Message>You have entered an invalid PIN. Please try again.</Message>
                                </Error>')

SELECT * FROM OverDraftLog

------------------------------------------------------------------------------------
---SavingsInterestRates-------------------------------------------------------------

CREATE TABLE SavingsInterestRates (
InterestSavingsRateID TINYINT PRIMARY KEY,
InterestRateValue DECIMAL(5, 2),
InterestRatesDescription VARCHAR(20))

INSERT INTO SavingsInterestRates VALUES
(1, 1.75, 'Basic Rate'),
(2, 2.00, 'Plus Rate'),
(3, 2.25, 'Premium Rate'),
(4, 2.50, 'Elite Rate'),
(5, 2.75, 'Luxury Rate')

SELECT * FROM SavingsInterestRates

------------------------------------------------------------------------------------
---FailedTransactionLog-------------------------------------------------------------

CREATE TABLE FailedTransactionLog (
FailedTransactionID INT PRIMARY KEY,
FailedTransactionErrorTypeID TINYINT not null,
FailedTransactionErrorTime DATETIME not null,
FailedTransactionXML XML)

INSERT INTO FailedTransactionLog VALUES
(1, 1, '2024-08-01 08:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(2, 2,'2024-08-02 09:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                                     <Error>
                                                          <UserLoginID>1</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(3, 3, '2024-08-03 10:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>1</Code>
                                                            <Description>Insufficient Funds </Description>
                                                            <Message> You do not have sufficient funds in your account. </Message>
                                                      </Error>'),
(4, 4, '2024-08-04 11:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                                      <Error>
                                                            <UserLoginID>3</UserLoginID>
                                                            <Code>8</Code>
                                                            <Description>Expired Card </Description>
                                                            <Message> Your card has expired. Apply for a new one. </Message>
                                                      </Error>'),
(5, 5, '2024-08-05 12:00:00', '<?xml version="1.0" encoding="utf-8"?>
                                <Error>
                                    <UserLoginID>2</UserLoginID>
                                    <Code>3</Code>
                                    <Description>Invalid PIN</Description>
                                    <Message>You have entered an invalid PIN. Please try again.</Message>
                                </Error>')

SELECT * FROM FailedTransactionLog

------------------------------------------------------------------------------------
---FailedTransactionErrorType-------------------------------------------------------

CREATE TABLE FailedTransactionErrorType (
FailedTransactionErrorTypeID TINYINT PRIMARY KEY,
FailedTransactionDescription VARCHAR(50) not null)

INSERT INTO FailedTransactionErrorType VALUES
(1, 'Card Expired'),
(2, 'Account Closed'),
(3, 'Technical Issue'),
(4, 'Insufficient Funds'),
(5, 'Transaction Not Allowed')

SELECT * FROM FailedTransactionErrorType

------------------------------------------------------------------------------------
---Login_Account--------------------------------------------------------------------

CREATE TABLE Login_Account (
UserLoginID SMALLINT not null,
AccountID INT not null)

INSERT INTO Login_Account VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5)

SELECT * FROM Login_Account

------------------------------------------------------------------------------------
---CustomerAccount------------------------------------------------------------------

CREATE TABLE CustomerAccount (
AccountID INT not null,
CustomerID INT not null)

INSERT INTO CustomerAccount VALUES
(1, 1001),
(2, 1002),
(3, 1003),
(4, 1004),
(5, 1005)

SELECT * FROM CustomerAccount

--------------------------------------------------------------------------------
--FOREIGN KEY-------------------------------------------------------------------

ALTER TABLE Customer
ADD CONSTRAINT Fk_UserLoginID_Customer 
FOREIGN KEY (UserLoginID) REFERENCES UserLogins(UserLoginID)

ALTER TABLE TransactionLog
ADD CONSTRAINT Fk_TransactionType_TransactionLog 
FOREIGN KEY (TransactionTypeID) REFERENCES TransactionType(TransactionTypeID),
CONSTRAINT Fk_Account_TransactionLog 
FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
CONSTRAINT Fk_Customer_TransactionLog 
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
CONSTRAINT Fk_Employee_TransactionLog 
FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
CONSTRAINT Fk_UserLogins_Customer 
FOREIGN KEY (UserLoginID) REFERENCES UserLogins(UserLoginID)

ALTER TABLE UserSecurityAnswers
ADD CONSTRAINT Fk_UserLogins_UserSecurityAnswers 
FOREIGN KEY (UserLoginID) REFERENCES UserLogins(UserLoginID),
CONSTRAINT Fk_UserSecurityQuestions_UserSecurityAnswers
FOREIGN KEY (UserSecurityQuestionID) REFERENCES UserSecurityQuestions(UserSecurityQuestionID)

ALTER TABLE Account
ADD CONSTRAINT Fk_AccountType_Account 
FOREIGN KEY (AccountTypeID) REFERENCES AccountType(AccountTypeID),
CONSTRAINT Fk_AccountStatusType_Account
FOREIGN KEY (AccountStatusTypeID) REFERENCES AccountStatusType(AccountStatusTypeID),
CONSTRAINT Fk_SavingsInterestRates_Account
FOREIGN KEY (InterestSavingsRateID) REFERENCES SavingsInterestRates(InterestSavingsRateID)

ALTER TABLE OverDraftLog
ADD CONSTRAINT Fk_Account_OverDraftLog
FOREIGN KEY (AccountID) REFERENCES Account(AccountID)

ALTER TABLE FailedTransactionLog
ADD CONSTRAINT Fk_FailedTransactionErrorType_FailedTransactionLog
FOREIGN KEY (FailedTransactionErrorTypeID) REFERENCES FailedTransactionErrorType(FailedTransactionErrorTypeID)

ALTER TABLE Login_Account
ADD CONSTRAINT Fk_UserLogins_Login_Account
FOREIGN KEY (UserLoginID) REFERENCES UserLogins(UserLoginID),
CONSTRAINT Fk_Account_Login_Account
FOREIGN KEY (AccountID) REFERENCES Account(AccountID)

ALTER TABLE CustomerAccount
ADD CONSTRAINT Fk_Account_CustomerAccount
FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
CONSTRAINT Fk_Customer_CustomerAccount
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)



-------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer1: Create a view to get all customers with checking account from ON province. */

CREATE VIEW CustomersAcc
AS
SELECT C.CustomerID, C.CustomerFirstName+' '+ C.CustomerLastName as [Full Name] , C.State, AccountTypeDescription
FROM Customer C
JOIN CustomerAccount CA ON C.CustomerID=CA.CustomerID
JOIN Account A ON CA.AccountID=A.AccountID
JOIN AccountType AT ON A.AccountTypeID=AT.AccountTypeID
WHERE C.State ='WA' and AT.AccountTypeDescription = 'Checking'

select * from CustomersAcc



-------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer2: Create a view to get all customers with total account balance (including interest rate) greater than 2500. */

CREATE VIEW CustomersTotalBalance 
AS
SELECT C.CustomerID, C.CustomerFirstName+' '+ C.CustomerLastName as [Full Name], A.CurrentBalance,InterestRateValue
FROM Customer C
JOIN CustomerAccount CA ON C.CustomerID = CA.CustomerID
JOIN Account A ON CA.AccountID = A.AccountID
JOIN SavingsInterestRates SR ON A.InterestSavingsRateID = SR.InterestSavingsRateID
WHERE (A.CurrentBalance * (1 + SR.InterestRateValue / 100)) > 5000;

select * from CustomersTotalBalance



------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer3: Create a view to get counts of checking and savings accounts by customer. */

CREATE VIEW CustomerAccCount AS
SELECT c.CustomerID, c.CustomerFirstName, c.CustomerLastName, c.City, c.State,
    COUNT(CASE WHEN at.AccountTypeDescription = 'Checking' THEN 1 END) AS CheckingCount,
    COUNT(CASE WHEN at.AccountTypeDescription = 'Savings' THEN 1 END) AS SavingsCount
FROM Customer c
    JOIN CustomerAccount ca ON c.CustomerID = ca.CustomerID
    JOIN Account a ON ca.AccountID = a.AccountID
    JOIN AccountType at ON a.AccountTypeID = at.AccountTypeID
GROUP BY
    c.CustomerID, c.CustomerFirstName, c.CustomerLastName, c.City, c.State;

select * from CustomerAccCount	
	

-------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer4: Create a view to get any particular user’s login and password using AccountId. */

CREATE VIEW UserPassAcc
AS
SELECT A.AccountID, UL.UserLogin, UL.UserPassword
FROM Account A
JOIN Login_Account LA ON A.AccountID = LA.AccountID
JOIN UserLogins UL ON LA.UserLoginID = UL.UserLoginID;

select * from UserPassAcc  


-------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer5: Create a view to get all customers’ overdraft amount. */

CREATE VIEW CustomerOverdraftsamount AS
SELECT 
    c.CustomerFirstName,
    c.CustomerLastName,
    a.CurrentBalance,
    o.OverDraftAmount
FROM Customer c
JOIN CustomerAccount ca ON c.CustomerID = ca.CustomerID
JOIN Account a ON ca.AccountID = a.AccountID
LEFT JOIN OverDraftLog o ON a.AccountID = o.AccountID
WHERE 
    a.CurrentBalance < 0;

	select * from CustomerOverdraftsamount


-------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer6: Create a stored procedure to add “User_” as a prefix to everyone’s login (username). */

CREATE PROCEDURE AddUser
AS
BEGIN
    select UserLoginID,'User_' + UserLogin 
    from UserLogins
END;

exec AddUser


-------------------------------------------------------------------------------------------------------------------------------------------------
/*Answer7: Create a stored procedure that accepts AccountId as a parameter and returns customer’s full name. */

CREATE PROCEDURE CustomerFullName_AccountID
    @AccountID INT
AS
BEGIN
    SELECT A.AccountID, C.CustomerFirstName+' '+ C.CustomerLastName as [Full Name]
    FROM Account A
    JOIN CustomerAccount CA ON A.AccountID = CA.AccountID
    JOIN Customer C ON CA.CustomerID = C.CustomerID
    WHERE A.AccountID = @AccountID;
END;

exec CustomerFullName_AccountID
@AccountID=1


--------------------------------------------------------------------------------------------------------------------------------------------------
/*Answer8: Create a stored procedure that takes a deposit as a parameter and updates CurrentBalance value for that particular account.*/ 

CREATE PROCEDURE Deposit_CurrentBalance
    @AccountID INT,
    @DepositAmount MONEY
AS
BEGIN
    UPDATE Account
    SET CurrentBalance = CurrentBalance + @DepositAmount
    WHERE AccountID = @AccountID;
END;

Select CurrentBalance [First Balance] 
from Account 
WHERE AccountId = 1

EXEC Deposit_CurrentBalance 
@AccountId=1, @DepositAmount=100;

SELECT CurrentBalance
FROM Account
WHERE AccountId = 1


--------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer9: Create a stored procedure that takes a withdrawal amount as a parameter and updates CurrentBalance value for that particular account */  

CREATE PROCEDURE withdrawal_CurrentBalance
    @AccountID INT,
    @withdrawalAmount MONEY
AS
BEGIN
    UPDATE Account
    SET CurrentBalance = CurrentBalance - @withdrawalAmount
    WHERE AccountID = @AccountID
END

Select CurrentBalance Previous_Balance 
from Account 
WHERE AccountId =1  

exec withdrawal_CurrentBalance
@AccountId=1, @withdrawalAmount=200;

SELECT CurrentBalance
FROM Account
WHERE AccountId =1 


--------------------------------------------------------------------------------------------------------------------------------------------------
/* Answer10: Write a query to remove SSN column from customer table. */

select * from Customer 

ALTER TABLE Customer
DROP COLUMN SSN;

select * from Customer 
