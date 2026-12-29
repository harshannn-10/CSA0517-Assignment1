USE Meridian_Museum;

-- Current population counts. Your generated lender count is already above 100,000.
SELECT COUNT(*) AS TotalPeople FROM Person;
SELECT COUNT(*) AS TotalLenders FROM LenderRole;
SELECT COUNT(*) AS TotalArtifacts FROM Artifact;

-- Example lookup by email; change to an email that exists in your data.
SELECT p.PersonID, p.GivenName, p.FamilyName, p.Email
FROM Person p
WHERE p.Email = 'bulk.lender5000@museum.test';

-- JOIN workload sample
SELECT p.PersonID, p.GivenName, p.FamilyName,
       l.LoanID, l.Status, l.DueDate
FROM Person p
JOIN LenderRole lr ON lr.PersonID = p.PersonID
LEFT JOIN Loan l ON l.LenderPersonID = lr.PersonID
LIMIT 100;

-- Check indexes on the tables
SHOW INDEX FROM Person;
SHOW INDEX FROM LenderRole;
SHOW INDEX FROM Loan;
SHOW INDEX FROM Loan_Object;

-- For the assignment, run each selected query at least five times after warm-up.
-- Record actual median elapsed time from Workbench. Do not fill invented timings.
-- Your current lender count is 111,221; do not run the old GenerateLenders procedure again.
