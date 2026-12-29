USE Meridian_Museum;

-- Q1: Open overdue loans
SELECT LoanID, LenderPersonID, DueDate, Status
FROM Loan
WHERE ReturnDate IS NULL AND DueDate < CURRENT_DATE;

-- Q2: Artifacts without a condition report
SELECT a.ArtifactID, a.AccessionNo, a.Title
FROM Artifact a
LEFT JOIN Condition_Report c ON c.ArtifactID = a.ArtifactID
WHERE c.ReportID IS NULL;

-- Q3: Artifacts included in each loan
SELECT l.LoanID, lo.ArtifactID, lo.ReceivedCondition, lo.LineValue
FROM Loan l
JOIN Loan_Object lo ON lo.LoanID = l.LoanID
ORDER BY l.LoanID, lo.ArtifactID;

-- Q4: Loan history for ArtifactID 1
SELECT l.LoanID, l.StartDate, l.DueDate, l.ReturnDate, l.Status
FROM Loan l
JOIN Loan_Object lo ON lo.LoanID = l.LoanID
WHERE lo.ArtifactID = 1
ORDER BY l.StartDate;

-- Q5: Condition evidence for ArtifactID 1
SELECT ReportID, ArtifactID, LoanID, ReportDate, Findings, EvidenceLocation
FROM Condition_Report
WHERE ArtifactID = 1
ORDER BY ReportDate;

-- Q6: Exhibition inventory and display slot
SELECT e.Name AS ExhibitionName, p.SlotNo, a.AccessionNo, a.Title,
       p.FromDate, p.ToDate
FROM Placement p
JOIN Exhibition e ON e.ExhibitionID = p.ExhibitionID
JOIN Artifact a ON a.ArtifactID = p.ArtifactID
ORDER BY e.Name, p.SlotNo;

-- Q7: Number of loans by lender
SELECT LenderPersonID, COUNT(*) AS LoanCount
FROM Loan
GROUP BY LenderPersonID
ORDER BY LoanCount DESC;

-- Q8: Number of artifact lines and declared value per loan
SELECT LoanID, COUNT(*) AS ArtifactCount,
       SUM(LineValue) AS TotalDeclaredValue
FROM Loan_Object
GROUP BY LoanID
ORDER BY LoanID;

-- Additional checks for report evidence
SELECT COUNT(*) AS TotalPeople FROM Person;
SELECT COUNT(*) AS TotalLenders FROM LenderRole;
SELECT COUNT(*) AS TotalArtifacts FROM Artifact;
SELECT COUNT(*) AS TotalLoans FROM Loan;
