use bank_loan;

-- Total Loan Applications
select count(*)  as  Total_Applications  from financial_loan ;
-- MTD Loan Applications
select count(*) as total_Applications from  financial_loan    where month(issue_date)=12;

-- PMTD Loan Applications
select count(*)  as total_Applications  from financial_loan  where month(issue_date)=11;

-- Total Funded Amount
select sum(loan_amount) as Total_Funded_Amount from  financial_loan ;

-- MTD Total Funded Amount
select sum(loan_amount) as Total_Funded_Amount from financial_loan where   month(issue_date)=12;

-- PMTD Total Funded Amount
select sum(loan_amount) as Total_Funded_Amount from financial_loan where   month(issue_date)=11;

-- Total Amount Received
select sum(total_payment) as Total_Amount_Collected   from financial_loan ;

-- MTD Total Amount Received
select sum(total_payment) as  Total_Amount_Collected from financial_loan where   month(issue_date)=12;

-- PMTD Total Amount Received
select sum(total_payment) as  Total_Amount_Collected from financial_loan where   month(issue_date)=11;

-- Average Interest Rate
select avg(int_rate) * 100 as Avg_Int_Rate from financial_loan ;

--  MTD Average Interest Rate
select avg(int_rate) * 100 as MTD_Avg_Int_Rate from financial_loan where  month(issue_date)=12;

-- PMTD Average Interest Rate
select avg(int_rate) * 100 as PMTD_Avg_Int_Rate from financial_loan where  month(issue_date)=11;

-- Avg DTI
 select  AVG(dti)*100 AS Avg_DTI FROM financial_loan;
 --  MTD Avg DTI
 select  AVG(dti)*100 AS MTD_Avg_DTI FROM financial_loan  where  month(issue_date)=12;
  --  PMTD Avg DTI
 select  AVG(dti)*100 AS PMTD_Avg_DTI FROM financial_loan  where  month(issue_date)=11;
 -- GOOD LOAN ISSUED
 SELECT 
ROUND(
    COUNT(CASE WHEN loan_status IN ('Fully Paid','Current') THEN 1 END) * 100.0
    / COUNT(*), 2
) AS Good_Loan_Percentage
FROM financial_loan;
-- Good Loan Applications
SELECT COUNT(id) AS Good_Loan_Applications FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Applications FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- Good Loan Amount Received
SELECT SUM(total_payment) AS Good_Loan_amount_received FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';
-- BAD LOAN ISSUED
SELECT 
ROUND(
    COUNT(CASE WHEN loan_status IN ('Charged Off') THEN 1 END) * 100.0
    / COUNT(*), 2
) AS Good_Loan_Percentage
FROM financial_loan;

-- Bad Loan Applications
SELECT COUNT(id) AS Bad_Loan_Applications FROM financial_loan
WHERE loan_status = 'Charged Off';

-- Bad Loan Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount FROM financial_loan
WHERE loan_status = 'Charged Off';

-- Bad Loan Amount Received
SELECT SUM(total_payment) AS Bad_Loan_amount_received FROM financial_loan
WHERE loan_status = 'Charged Off';

-- LOAN STATUS
	SELECT
        loan_status,
        COUNT(id) AS LoanCount,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
    FROM
        financial_loan
    GROUP BY
        loan_status;